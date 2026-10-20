##########################################
# 
# LLVM IR to LLVM-IRML Program
# Copyright: Tsunashima, Ryuta
# LLVM-IRML is a XML format for LLVM-IR.
# 
##########################################

import sys
from lxml import etree
import re

args = sys.argv
input_file_name = args[1]

brank_line_count = 0
header = None
isGetFuncName = False
isDefine = False
body = None
attrs_tag = None

def extract_func_args(func_name, args, func_args_info):
    for _arg in func_args_info:
        _arg_info = _arg.strip().split(' ')
        _arg_tag = etree.SubElement(args, 'arg')
        _type = etree.SubElement(_arg_tag, 'type')
        _value = etree.SubElement(_arg_tag, 'value')
        if len(_arg_info) == 2:
            _type.text = _arg_info[0]
            _value.text = _arg_info[1]
        elif len(_arg_info) == 3:
            _type.text = _arg_info[0]
            etree.SubElement(_arg_tag, _arg_info[1]) # _noundef
            _value.text = _arg_info[2]
        elif len(_arg_info) == 4:
            _type.text = _arg_info[0]
            etree.SubElement(_arg_tag, _arg_info[1]) # _noundef
            etree.SubElement(_arg_tag, _arg_info[2]) # _nonnull
            _value.text = _arg_info[3]
        else:
            print('no support now: func args')
            print(func_name.text)
            exit(1)
            
# 関数名の前のキーワードを子要素に追加
def extract_func_type(parent_tag, splited_line, type_name, i):
    j = i - 1
    type_name.text = splited_line[j]
    while 1:
        j-=1
        if splited_line[j] == parent_tag.tag:
            break
        etree.SubElement(parent_tag, splited_line[j])

# tree = etree.parse(input_file_name)  # ElementTreeオブジェクト
root = etree.Element('LLVM-IRML')
with open(input_file_name, 'r') as f:
    for lineno, line in enumerate(f):
        if not line.strip():
            brank_line_count += 1
        else:
            # コメント
            if line.startswith(';'):
                # ヘッダーだったら
                if brank_line_count == 0:
                    header = etree.SubElement(root, 'header')
                    # ; を除いた文字列を、=か:で1回分割
                    _result_split = re.split('[=:]', line.lstrip('; '), 1)
                    header.attrib[_result_split[0].strip()] = _result_split[1].strip().strip("'")
                else:
                    # ; を除いた文字列を、=か:で1回分割
                    _result_split = re.split('[=:]', line.lstrip('; '), 1)
                    attrs_tag = etree.SubElement(root, _result_split[0].strip().replace(' ', '_'))
                    attrs_tag.attrib['description'] = _result_split[1].strip()            
            elif line.startswith('%'):
                # 文字列を=か:で1回分割
                _result_split = re.split('[=:]', line.strip(), 1)
                if _result_split[0].startswith('%class'):
                    _class = etree.SubElement(root, 'class')
                    _class_name = etree.SubElement(_class, _result_split[0].split('.')[1].strip())
                    _type = etree.SubElement(_class, 'type')
                    _type_name = etree.SubElement(_type, re.split(r' \s*(?![^{\}]*\})', _result_split[1].strip())[1].strip(' {}')) 
                else:
                    _left_var = etree.SubElement(root, 'left_var')
                    _left_var.text = _result_split[0].strip()
                    _right_var = etree.SubElement(root, 'right_var')
                    _right_var.text = _result_split[1].strip()
            else:
                # ヘッダーだったら
                if brank_line_count == 0:
                    # 文字列を=か:で1回分割
                    _result_split = re.split('[=:]', line.strip(), 1)
                    # ヘッダータグの属性に追加
                    header.attrib[_result_split[0].strip().replace(' ', '_')] = _result_split[1].strip().strip('"')
                elif line.startswith('define '):
                    isDefine = True
                    # 丸括弧の内側を除いた空白文字で分割
                    _result_split = re.split(r' \s*(?![^()]*\))', line.strip())
                    define_tag = etree.SubElement(attrs_tag, _result_split[0])
                    type_name = etree.SubElement(define_tag, 'type')
                    func_name = etree.SubElement(define_tag, 'func_name')
                    args = etree.SubElement(define_tag, 'args')
                    attrs = etree.SubElement(define_tag, 'attrs')
                    metadata = etree.SubElement(define_tag, 'metadata')
                    # メタデータは2データで1セットなので、カンマの代わりに監視
                    is_metadata = False
                    for i in range(len(_result_split)):
                        # 関数名を見つけるまで探して、見つけたら遡って型を確認
                        if _result_split[i].startswith('@') and _result_split[i].endswith(')'):
                            isGetFuncName = True
                            _func_info = _result_split[i].rstrip(')').split('(')
                            func_name.text = _func_info[0]
                            _func_args_info = _func_info[1].split(',')
                            extract_func_args(func_name, args, _func_args_info)
                            # 関数名の前のキーワードをdefineの子要素に追加
                            extract_func_type(define_tag, _result_split, type_name, i)
                        # 最後まで行ったらフラグをリセットしてループ終了
                        elif _result_split[i] == '{':
                            isGetFuncName = False
                            break
                        else:
                            # 関数名の後ろから { の前までに存在するコメントなどをdefineの子要素に追加
                                # 関数名より前では何もしない
                            if isGetFuncName:
                                if _result_split[i].startswith('#'):
                                    _attribute = etree.SubElement(attrs, 'attribute')
                                    _attribute.text = _result_split[i]
                                elif _result_split[i].startswith('!'):
                                    if not is_metadata:
                                        _data = etree.SubElement(metadata, 'data')
                                        _name = etree.SubElement(_data, 'name')
                                        _name.text = _result_split[i]
                                        is_metadata = True
                                    else:
                                        _value = etree.SubElement(_data, 'value')
                                        _value.text = _result_split[i].rstrip(", ")
                                        # フラグをリセット
                                        is_metadata = False
                                else:
                                    etree.SubElement(define_tag, _result_split[i])
                    body = etree.SubElement(define_tag, 'body')
                elif isDefine:
                    _right_comma_count = -1
                    line_strip = line.strip()
                    if line_strip.startswith('%') and '=' in line_strip:
                        # _result_split = re.split(r' (?![^[\]]*\])', line_strip)
                        _result_split = re.split(r'\s*=\s*', line_strip)
                        print(_result_split)
                        _right_comma_split = _result_split[1].split(',')
                        print(_right_comma_split)
                        # 丸括弧と角括弧の外側にある空白文字で分割
                        _inst_split = re.split(r' \s*(?![^()]*\))(?![^[\]]*\])', _right_comma_split[0])
                        print(_inst_split)
                        _inst = etree.SubElement(body, _inst_split[0])
                        _output = etree.SubElement(_inst, 'output')
                        _output.text = _result_split[0]
                        if _inst_split[0] == 'alloca':
                            # 入れ子の処理をする
# []が複数繰り返される場合に対応する
                            _size_info = _inst_split[1].strip(',[]').split(' ')
                            print(_size_info)
                            _type = etree.SubElement(_inst, 'type')
# 要修正（openacc.llが通んない）
                            # _type.text = _size_info[2]
                            _len = etree.SubElement(_inst, 'len')
                            _len.text = _size_info[0]

                            # 空白文字で分割
                            _right_2nd_split = re.split(r' \s*', _right_comma_split[1].strip())
                            print(_right_2nd_split)
                            if _right_2nd_split[0] == 'align':
                                _align = etree.SubElement(_inst, 'align')
                                _align.text = _right_2nd_split[1]
                            else:
                                print('inst error: alloca')
                                exit(1)
                            _right_comma_count = 1
                        
                        elif _inst_split[0] == 'getelementptr':
# 作る
                            pass
                        
                        elif _inst_split[0] == 'phi':
# 作る
                            pass

# 以下、カンマの数をカウントする方式にしたほうが良さそう
    # そうしないと特に型が複数キーワードの時に死ぬ
    # カンマよりはnuwやnswの有無で判定したほうが良い
                        
# 暫定（本来不要）
                        elif _inst_split[0] == 'add' or _inst_split[0] == 'icmp':
                            pass
                        
                        
                        # elif _inst_split[0] == 'load':
                        elif len(_inst_split) == 2:
                            _type = etree.SubElement(_inst, 'type')
                            _type.text = _inst_split[1]
                            _input = etree.SubElement(_inst, 'input')
                            _right_2nd_split = re.split(r' \s*', _right_comma_split[1].strip())
                            # LLVM 15以降（完全移行は17）の仕様に対応
                            if _right_2nd_split[0] == 'ptr':
                                _ptr = etree.SubElement(_input, 'ptr')
                                _ptr.text = _right_2nd_split[1]
                            else:
                                print('inst error: load\n')
                                exit(1)
                            _align = etree.SubElement(_input, 'align')
                            _right_3nd_split = re.split(r' \s*', _right_comma_split[2].strip())
                            _align.text = _right_3nd_split[1]
                            _right_comma_count = 2
                        
                        elif len(_inst_split) == 3:
                            _type = etree.SubElement(_inst, 'type')
                            _type.text = _inst_split[1]
                            _input1 = etree.SubElement(_inst, 'input1')
                            _input1.text = _inst_split[2]
                            _input2 = etree.SubElement(_inst, 'input2')
                            _input2.text = _right_comma_split[1].strip()
                            _right_comma_count = 1
                            
                        else:
                            print('no support now: inst: ' + _inst_split[0])
                            exit(1)
                            
                        _attrs = etree.SubElement(_inst, 'attrs')
                        _metadata = etree.SubElement(_inst, 'metadata')
                        while 1:
                            _right_comma_count+=1
                            print(_inst_split[0])
                            print(str(_right_comma_count))
                            if _right_comma_count < 0 or _right_comma_count >= len(_right_comma_split):
                                break
                            _str_list =  re.split(r' \s*', _right_comma_split[_right_comma_count].strip())
                            if _str_list[0].startswith('#'):
                                _attribute = etree.SubElement(_attrs, 'attribute')
                                _name = etree.SubElement(_attribute, 'name')
                                _name.text = _str_list[0]
                                _value = etree.SubElement(_attribute, 'value')
                                _value.text = _str_list[1]
                            elif _str_list[0].startswith('!'):
                                _data = etree.SubElement(_metadata, 'data')
                                _name = etree.SubElement(_data, 'name')
                                _name.text = _str_list[0]
                                _value = etree.SubElement(_data, 'value')
                                _value.text = _str_list[1]
                            else:
                                for k in range(len(_str_list)):
                                    _data = etree.SubElement(_inst, 'data')
                                    _data.text = _str_list[k]
                    elif line_strip.startswith('call '):
                        # 丸括弧の外側にある空白文字で分割
                        _result_split = re.split(r' \s*(?![^()]*\))', line_strip)
                        call_tag = etree.SubElement(body, _result_split[0])
                        type_name = etree.SubElement(call_tag, 'type')
                        func_name = etree.SubElement(call_tag, 'func_name')
                        args = etree.SubElement(call_tag, 'args')
                        attrs = etree.SubElement(call_tag, 'attrs')
                        metadata = etree.SubElement(call_tag, 'metadata')
                        # メタデータは2データで1セットなので、カンマの代わりに監視
                        is_metadata = False
                        for i in range(len(_result_split)):
                            # 関数名を見つけるまで探して、見つけたら遡って型を確認
                            if _result_split[i].startswith('@') and (_result_split[i].endswith(')') or _result_split[i].endswith('),')):
                                isGetFuncName = True
                                _func_info = _result_split[i].removesuffix(',').removesuffix(')').split('(')
                                func_name.text = _func_info[0]
                                _func_args_info = _func_info[1].split(',')
                                extract_func_args(func_name, args, _func_args_info)
                                # 関数名の前のキーワードをcallの子要素に追加
                                extract_func_type(call_tag, _result_split, type_name, i)
                            else:
                                # 関数名の後ろのコメントなどをcallの子要素に追加
                                    # 関数名より前では何もしない
                                if isGetFuncName:
                                    if _result_split[i].startswith('#'):
                                        _attribute = etree.SubElement(attrs, 'attribute')
                                        _attribute.text = _result_split[i].rstrip(", ")
                                    elif _result_split[i].startswith('!'):
                                        if not is_metadata:
                                            _data = etree.SubElement(metadata, 'data')
                                            _name = etree.SubElement(_data, 'name')
                                            _name.text = _result_split[i]
                                            is_metadata = True
                                        else:
                                            _value = etree.SubElement(_data, 'value')
                                            _value.text = _result_split[i].rstrip(", ")
                                            # フラグをリセット
                                            is_metadata = False
                                    else:
                                        etree.SubElement(call_tag, _result_split[i])
                                # 最後まで行ったらフラグをリセットしてループ終了
                                if i == len(_result_split) - 1:
                                    isGetFuncName = False
                                    break
                    elif line_strip.startswith('store '):
                        _inst = etree.SubElement(body, line_strip.split()[0])
                        _type = etree.SubElement(_inst, 'type')
                        _input = etree.SubElement(_inst, 'input')
                        _output = etree.SubElement(_inst, 'output')
                        _metadata = etree.SubElement(_inst, 'metadata')
                        _result_split = re.split(r',\s*', line_strip.removeprefix("store").strip())
                        for i, _operand in enumerate(_result_split):
                            _operand_split = re.split(r' \s*', _operand)
                            if i == 0:
                                _type.text = _operand_split[0]
                                _input.text = _operand_split[1]
                            elif i == 1:
                                # LLVM 15以降（完全移行は17）の仕様に対応
                                _ptr = etree.SubElement(_output, 'ptr')
                                _ptr.text = _operand_split[1]
                            elif i == 2 and _operand_split[0] == 'align':
                                _align = etree.SubElement(_output, 'align')
                                _align.text = _operand_split[1]
                            elif _operand_split[0].startswith("!"):
                                _data = etree.SubElement(_metadata, 'data')
                                _name = etree.SubElement(_data, 'name')
                                _name.text = _operand_split[0]
                                _value = etree.SubElement(_data, 'value')
                                _value.text = _operand_split[1]
                    elif line_strip.startswith('ret '):
                        _result_split = re.split(r',\s*', line_strip.strip())
                        _inst_split = _result_split[0].split()
                        _inst = etree.SubElement(body, _inst_split[0])
                        _type = etree.SubElement(_inst, 'type')
                        _type.text = _inst_split[1]
                        if len(_inst_split) == 3:
                            _value = etree.SubElement(_inst, "value")
                            _value.text = _inst_split[2]
                        if len(_result_split) >= 2:
                            if _result_split[1].startswith("!"):
                                _metadata = etree.SubElement(_inst, 'metadata')
                                for i in range(1, len(_result_split)):
                                    _meta_split = _result_split[i].split()
                                    _data = etree.SubElement(_metadata, 'data')
                                    _name = etree.SubElement(_data, 'name')
                                    _name.text = _meta_split[0]
                                    _value = etree.SubElement(_data, 'value')
                                    _value.text = _meta_split[1]
# 他もこれと同様に、カンマで区切ったあとに!を探して、!の手前までの長さを記録する方式にした方が良い
                    elif line_strip.startswith('br '):
                        _result_split = re.split(r',\s*', line_strip.strip())
                        _len_result_split = len(_result_split)
                        for i in range(len(_result_split)):
                            if _result_split[i].startswith("!"):
                                _len_result_split = i
                                break
                        # 無条件分岐
                        if _len_result_split == 1:
                            _inst_split = _result_split[0].split()
                            _inst = etree.SubElement(body, _inst_split[0])
                            _label = etree.SubElement(_inst, _inst_split[1])
                            _label.text = _inst_split[2]
                        # 条件分岐
                        else:
                            _inst_split = _result_split[0].split()
                            _inst = etree.SubElement(body, _inst_split[0])
                            _type = etree.SubElement(_inst, 'type')
                            _type.text = _inst_split[1]
                            _label_split_1 = _result_split[1].split()
                            _label = etree.SubElement(_inst, _label_split_1[0])
                            _label.text = _label_split_1[1]
                            _label_split_2 = _result_split[2].split()
                            _label = etree.SubElement(_inst, _label_split_2[0])
                            _label.text = _label_split_2[1]
                        # メタデータの処理
                        if len(_result_split) >= _len_result_split:
                            if _result_split[_len_result_split].startswith("!"):
                                _metadata = etree.SubElement(_inst, 'metadata')
                                for i in range(_len_result_split, len(_result_split)):
                                    _meta_split = _result_split[i].split()
                                    _data = etree.SubElement(_metadata, 'data')
                                    _name = etree.SubElement(_data, 'name')
                                    _name.text = _meta_split[0]
                                    _value = etree.SubElement(_data, 'value')
                                    _value.text = _meta_split[1]                        
                    # defineのbody終了
                    elif line.strip() == '}':
                        if isDefine:
                            isDefine = False
                            isGetFuncName = False
                    else:
                        # まあ今んところいらないけど一応実装しておきたい
                        pass
                # 以下、先頭が;かdefine、%以外
                    # 今は実装しなくていいかも
                    # 牧野版で使ってるのが確認できた場合や必要になったら実装する
                else:
                    pass

tree = etree.ElementTree(root)
tree.write(input_file_name.removesuffix('.ll') + '_LLVMIR.xml', pretty_print=True, xml_declaration=True, encoding='utf-8')
