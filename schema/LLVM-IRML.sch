<?xml version="1.0" encoding="UTF-8"?>
<!--
  LLVM-IRML: ISO Schematron rules (query binding xslt, XPath 1.0).

  These check the conditions of LLVM-IRML-spec.md that the XML Schema
  (LLVM-IRML.xsd, chapter 22) cannot state: the order of children, which
  elements may or must appear together, and references between parts of
  the document (block labels, attribute groups, metadata, named types).
  Every assertion names the section of the specification it comes from.
-->
<sch:schema xmlns:sch="http://purl.oclc.org/dsdl/schematron"
            xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
            queryBinding="xslt">

  <sch:title>LLVM-IRML rules</sch:title>

  <!-- Look-up tables for references. -->
  <xsl:key name="block" match="block"
           use="concat(generate-id(ancestor::define), '|%', label/name)"/>
  <xsl:key name="attrgroup" match="attribute_group" use="id"/>
  <xsl:key name="mdnode" match="metadata_def" use="name"/>
  <xsl:key name="struct" match="ident_struct" use="name"/>
  <xsl:key name="packed" match="ident_packed_struct" use="name"/>
  <xsl:key name="gvname" match="define/func_name | declare/func_name | global/name"
           use="."/>

  <!-- Two phases (section 22.1).  "structure" checks the document with its
       <comment> elements (IR comments, section 3.1) removed, so that the rules
       about the order and number of children see only the structure;
       "comments" checks the <comment> elements in the document as it is. -->
  <sch:phase id="structure">
    <sch:active pattern="document"/>
    <sch:active pattern="function"/>
    <sch:active pattern="function-kind"/>
    <sch:active pattern="attribute-references"/>
    <sch:active pattern="block"/>
    <sch:active pattern="instruction"/>
    <sch:active pattern="instruction-kind"/>
    <sch:active pattern="instruction-parts"/>
    <sch:active pattern="undefined-instruction"/>
    <sch:active pattern="types"/>
    <sch:active pattern="globals"/>
    <sch:active pattern="metadata"/>
    <sch:active pattern="summary"/>
    <sch:active pattern="unparsed"/>
    <sch:active pattern="delimiters"/>
  </sch:phase>
  <sch:phase id="comments">
    <sch:active pattern="comment-elements"/>
  </sch:phase>

  <!-- ================================================ delimiters (3.2) -->
  <!-- The content of an element is one token.  A delimiter (white space,
       `,`, `;`, `|`) may appear only in the exceptions of 3.2: a quoted
       string or name, an element holding a string without its quotes, and
       metadata contents. -->
  <sch:pattern id="delimiters">
    <sch:rule context="*[not(*)][normalize-space(.) != ''][string-length(.) != string-length(translate(., ' &#9;&#10;&#13;,;|', ''))]">
      <sch:let name="t" value="string(.)"/>
      <sch:let name="quoted" value="string-length($t) - string-length(translate($t, '&quot;', '')) = 2
                    and substring($t, string-length($t)) = '&quot;'
                    and (starts-with($t, '&quot;') or (substring($t, 2, 1) = '&quot;' and contains('%@$!c', substring($t, 1, 1))))"/>
      <sch:let name="unquoted_string" value="self::asm_string or self::constraints or self::module_asm
                    or parent::string_attr or self::section or self::partition or self::gc
                    or self::code_model or self::syncscope or self::tag[parent::bundle]
                    or self::name[parent::target_ext]"/>
      <sch:let name="metadata" value="ancestor::metadata_def or ancestor::named_metadata
                    or ancestor::*[starts-with(local-name(), 'DI')]
                    or self::value[parent::data[parent::metadata]] or starts-with($t, '!')
                    or ancestor::summary"/>
      <sch:let name="free" value="ancestor-or-self::unparsed or ancestor-or-self::comment"/>
      <sch:assert test="$quoted or $unquoted_string or $metadata or $free">3.2: the content of &lt;<sch:name/>&gt; holds a delimiter: <sch:value-of select="$t"/></sch:assert>
    </sch:rule>
  </sch:pattern>

  <!-- ===================================================== document (3) -->
  <sch:pattern id="document">
    <sch:rule context="/LLVM-IRML/module_asms | /LLVM-IRML/comdats | /LLVM-IRML/globals
                       | /LLVM-IRML/declarations | /LLVM-IRML/attribute_groups
                       | /LLVM-IRML/metadata_defs | /LLVM-IRML/uselistorders
                       | /LLVM-IRML/unparsed">
      <sch:assert test="*">chapter 3: a section element with no item is not output (&lt;<sch:name/>&gt;).</sch:assert>
      <sch:assert test="not(preceding-sibling::*[1][name() = name(current())])">chapter 3: consecutive items of one kind form one section; &lt;<sch:name/>&gt; follows another &lt;<sch:name/>&gt;.</sch:assert>
    </sch:rule>
  </sch:pattern>

  <!-- ============================================ functions (6.1, 6.2) -->
  <sch:pattern id="function">
    <sch:rule context="define | declare">
      <sch:let name="f" value="func_name"/>
      <sch:assert test="*[1][self::type]">6.2: the first child of &lt;<sch:name/>&gt; <sch:value-of select="$f"/> is &lt;type&gt;.</sch:assert>
      <sch:assert test="count(func_name) = 1 and count(args) = 1">6.2: &lt;<sch:name/>&gt; has one &lt;func_name&gt; and one &lt;args&gt;.</sch:assert>
      <sch:assert test="func_name/following-sibling::*[1][self::args]">6.2: &lt;args&gt; follows &lt;func_name&gt; (<sch:value-of select="$f"/>).</sch:assert>
      <!-- The return type `ptr addrspace(N)` is <type>ptr</type><addrspace>N</addrspace> (7.3), so <ret_attrs> may follow that <addrspace>. -->
      <sch:assert test="not(ret_attrs) or (ret_attrs/preceding-sibling::*[1][self::type or (self::addrspace and preceding-sibling::*[1][self::type])] and ret_attrs/following-sibling::func_name)">6.2: &lt;ret_attrs&gt; follows the return type directly and comes before &lt;func_name&gt; (<sch:value-of select="$f"/>).</sch:assert>
      <sch:assert test="count(attrs) = 1 and count(metadata) = 1">6.2: &lt;attrs&gt; and &lt;metadata&gt; are always output (<sch:value-of select="$f"/>).</sch:assert>
      <sch:assert test="attrs/following-sibling::*[1][self::metadata]">6.2: &lt;metadata&gt; follows &lt;attrs&gt; directly (<sch:value-of select="$f"/>).</sch:assert>
      <sch:assert test="args/following-sibling::attrs">6.2/6.3: modifiers and &lt;attrs&gt; come after &lt;args&gt; (<sch:value-of select="$f"/>).</sch:assert>
      <sch:assert test="*[last()][self::Function_Attrs] and count(Function_Attrs) = 1">6.1: &lt;Function_Attrs&gt; is the last child (<sch:value-of select="$f"/>).</sch:assert>
      <sch:assert test="not(block[following-sibling::metadata]) and not(uselistorders[following-sibling::block])">6.2: blocks follow &lt;metadata&gt;, and &lt;uselistorders&gt; follows the blocks (<sch:value-of select="$f"/>).</sch:assert>
      <sch:assert test="count(key('gvname', $f)) = 1">22.1: global names are unique (<sch:value-of select="$f"/>).</sch:assert>
    </sch:rule>
  </sch:pattern>

  <!-- In a pattern, a node is checked only by the first rule whose context
       matches it, so rules for the same nodes go in separate patterns. -->
  <sch:pattern id="function-kind">
    <sch:rule context="define">
      <sch:assert test="block">6.2: &lt;define&gt; <sch:value-of select="func_name"/> has at least one &lt;block&gt;.</sch:assert>
    </sch:rule>
    <sch:rule context="declare">
      <sch:assert test="not(block) and not(uselistorders)">chapter 12: &lt;declare&gt; <sch:value-of select="func_name"/> has no &lt;block&gt;.</sch:assert>
    </sch:rule>
  </sch:pattern>

  <sch:pattern id="attribute-references">
    <!-- A reference to an undefined attribute group is accepted by the
         18.1.3 parser, which merges only the groups it finds
         (validateEndOfModule), so this is a warning, not an error. -->
    <sch:rule context="attrs/attribute">
      <sch:report test="not(key('attrgroup', .))" role="warning">section 9.3, chapter 13: attribute group <sch:value-of select="."/> is not defined by an &lt;attribute_group&gt; (LLVM ignores it).</sch:report>
    </sch:rule>
  </sch:pattern>

  <!-- ===================================================== blocks (8) -->
  <sch:pattern id="block">
    <sch:rule context="block">
      <sch:assert test="label/name or not(preceding-sibling::block)">chapter 8: only the entry block may have an empty &lt;label/&gt;.</sch:assert>
    </sch:rule>
    <!-- References to blocks of the same function.  An entry block without a
         label has an implicit number: the one after the unnamed (numbered)
         arguments, as LLVM numbers unnamed arguments, then the unnamed entry
         block, in order (LangRef: "basic blocks and unnamed function
         parameters are included in this numbering"). -->
    <sch:rule context="dest | switch/default | normal | fallthrough | indirect | handler
                       | incoming/label | unwind[not(*)][not(parent::inline_asm)] | iftrue[not(*)] | iffalse[not(*)]">
      <sch:let name="d" value="ancestor::define[1]"/>
      <sch:let name="entry" value="concat('%', count($d/args/arg[starts-with(value, '%')
                        and string-length(value) &gt; 1
                        and translate(substring(value, 2), '0123456789', '') = '']))"/>
      <sch:assert test="key('block', concat(generate-id($d), '|', normalize-space(.)))
                        or (not($d/block[1]/label/name) and normalize-space(.) = $entry)">chapter 8, section 10.8: &lt;<sch:name/>&gt; <sch:value-of select="."/> names no block of <sch:value-of select="$d/func_name"/>.</sch:assert>
    </sch:rule>
  </sch:pattern>

  <!-- ========================================== instructions (9, 10) -->
  <sch:pattern id="instruction">
    <sch:rule context="body/*[not(starts-with(local-name(), 'dbg_'))]">
      <sch:assert test="count(metadata) = 1">9.4: every instruction has one &lt;metadata&gt; (&lt;<sch:name/>&gt;).</sch:assert>
      <sch:assert test="*[not(self::unparsed)][last()][self::metadata]">9.4: &lt;metadata&gt; is the last child of &lt;<sch:name/>&gt; except &lt;unparsed&gt;.</sch:assert>
      <sch:assert test="not(self::call or self::invoke or self::callbr) or count(attrs) = 1">9.3: &lt;<sch:name/>&gt; always has &lt;attrs&gt;.</sch:assert>
      <sch:assert test="self::call or self::invoke or self::callbr or not(attrs)">9.3: only call, invoke and callbr have &lt;attrs&gt; (&lt;<sch:name/>&gt;).</sch:assert>
      <sch:assert test="self::store or not(output) or *[1][self::output]">9.1: &lt;output&gt; is the first child of &lt;<sch:name/>&gt;.</sch:assert>
    </sch:rule>
  </sch:pattern>

  <sch:pattern id="instruction-kind">
    <sch:rule context="store">
      <sch:assert test="output/ptr">9.1/10.5: the &lt;output&gt; of &lt;store&gt; holds the pointer in &lt;ptr&gt;.</sch:assert>
    </sch:rule>
    <sch:rule context="br">
      <sch:assert test="(dest and not(input)) or (input and iftrue and iffalse and not(dest))">10.8: &lt;br&gt; has either &lt;dest&gt;, or &lt;input&gt; with &lt;iftrue&gt; and &lt;iffalse&gt;.</sch:assert>
    </sch:rule>
    <sch:rule context="cmpxchg">
      <sch:assert test="input and cmp and new">10.13: &lt;cmpxchg&gt; has &lt;input&gt;, &lt;cmp&gt; and &lt;new&gt;.</sch:assert>
      <sch:assert test="success and failure">10.13: &lt;cmpxchg&gt; has both &lt;success&gt; and &lt;failure&gt;.</sch:assert>
    </sch:rule>
  </sch:pattern>

  <!-- An undefined instruction (10.15): an opcode the schema does not
       enumerate, which <body> accepts with lax processing (chapter 22).  Its
       structure is fixed here: <output> first (optional), then the operands as
       <input> (one operand) or <input1> .. <inputN> (several, numbered from 1
       without gaps), each holding <type> and <value>, <align> aside, and
       <metadata> last. -->
  <sch:pattern id="undefined-instruction">
        <sch:rule context="body/*[not(starts-with(local-name(), 'dbg_'))][not(contains(' add addrspacecast alloca and ashr atomicrmw bitcast br call callbr catchpad catchret catchswitch cleanuppad cleanupret cmpxchg extractelement extractvalue fadd fcmp fdiv fence fmul fneg fpext fptosi fptoui fptrunc freeze frem fsub getelementptr icmp indirectbr insertelement insertvalue inttoptr invoke landingpad load lshr mul or phi ptrtoaddr ptrtoint resume ret sdiv select sext shl shufflevector sitofp srem store sub switch trunc udiv uitofp unreachable urem va_arg xor zext ', concat(' ', local-name(), ' ')))]">
      <sch:assert test="not(*[not(self::output or self::metadata or self::unparsed or self::align or self::input or (starts-with(local-name(), 'input') and string-length(local-name()) &gt; 5 and translate(substring(local-name(), 6), '0123456789', '') = ''))])">10.15: an undefined instruction &lt;<sch:name/>&gt; has only &lt;output&gt;, &lt;input&gt; or &lt;inputN&gt;, &lt;align&gt; and &lt;metadata&gt;.</sch:assert>
      <sch:assert test="not(*[starts-with(local-name(), 'input')][not(type) or not(value)])">10.15: every operand of &lt;<sch:name/>&gt; holds &lt;type&gt; and &lt;value&gt;.</sch:assert>
      <sch:assert test="not(input and *[starts-with(local-name(), 'input')][local-name() != 'input']) and count(input) &lt;= 1">10.15: &lt;<sch:name/>&gt; has either one &lt;input&gt; or numbered &lt;input1&gt; .. &lt;inputN&gt;.</sch:assert>
      <sch:assert test="count(*[starts-with(local-name(), 'input')][local-name() != 'input']) != 1">10.15: a single operand of &lt;<sch:name/>&gt; is &lt;input&gt;, not &lt;input1&gt;.</sch:assert>
      <sch:assert test="not(*[starts-with(local-name(), 'input')][local-name() != 'input'][number(substring(local-name(), 6)) &gt; count(../*[starts-with(local-name(), 'input')][local-name() != 'input'])]) and not(*[starts-with(local-name(), 'input')][local-name() = local-name(preceding-sibling::*[starts-with(local-name(), 'input')])])">10.15: the operands of &lt;<sch:name/>&gt; are numbered &lt;input1&gt; .. &lt;inputN&gt; without gaps or repeats.</sch:assert>
      <sch:assert test="count(align) &lt;= 1 and not(align[translate(normalize-space(.), '0123456789', '') != '' or normalize-space(.) = ''])">10.15: &lt;align&gt; of &lt;<sch:name/>&gt; is one decimal number.</sch:assert>
    </sch:rule>
  </sch:pattern>

  <sch:pattern id="instruction-parts">
    <sch:rule context="phi/incomings/incoming">
      <sch:assert test="value and label">10.10: each &lt;incoming&gt; has &lt;value&gt; and &lt;label&gt;.</sch:assert>
    </sch:rule>
    <!-- The <unwind> of invoke, callbr, catchswitch and cleanupret (10.7,
         10.14); the empty <unwind/> flag of <inline_asm> (10.7) is another
         element of the same name. -->
    <sch:rule context="unwind[not(parent::inline_asm)]">
      <sch:assert test="(normalize-space(text()) != '' and not(*)) or (count(*) = 1 and caller and normalize-space(text()) = '')">10.14: &lt;unwind&gt; holds either a block or &lt;caller/&gt;.</sch:assert>
    </sch:rule>
    <!-- <flag> holds the optimization flags, in the order the IR printer
         writes them (WriteOptimizationInfo; 9.2). -->
    <sch:rule context="flag">
      <sch:let name="fmf" value="reassoc | nnan | ninf | nsz | arcp | contract | afn"/>
      <sch:assert test="*">9.2: &lt;flag&gt; is output only when an optimization flag is written.</sch:assert>
      <sch:assert test="count(../flag) = 1">9.2: an instruction has at most one &lt;flag&gt;.</sch:assert>
      <sch:assert test="not(fast and $fmf) and count($fmf) &lt; 7">9.2: &lt;fast/&gt; stands for all seven fast-math flags and is not written with them.</sch:assert>
      <sch:assert test="not(inbounds and nusw)">9.2: &lt;inbounds/&gt; implies nusw and is not written with &lt;nusw/&gt;.</sch:assert>
      <sch:assert test="not(fast or $fmf) or parent::fneg or parent::fadd or parent::fsub or parent::fmul or parent::fdiv or parent::frem or parent::fcmp or parent::phi or parent::select or parent::call">9.2: fast-math flags appear only on fneg, fadd, fsub, fmul, fdiv, frem, fcmp, phi, select and call, not on &lt;<sch:value-of select="name(..)"/>&gt;.</sch:assert>
      <sch:assert test="not(nuw or nsw) or parent::add or parent::sub or parent::mul or parent::shl or parent::trunc or parent::getelementptr">9.2: nuw/nsw appear only on add, sub, mul, shl (and trunc, getelementptr as preparatory definitions), not on &lt;<sch:value-of select="name(..)"/>&gt;.</sch:assert>
      <sch:assert test="not(parent::getelementptr) or not(nsw)">9.2: getelementptr does not take nsw.</sch:assert>
      <sch:assert test="not(exact) or parent::udiv or parent::sdiv or parent::lshr or parent::ashr">9.2: exact appears only on udiv, sdiv, lshr and ashr.</sch:assert>
      <sch:assert test="not(disjoint) or parent::or">9.2: disjoint appears only on or.</sch:assert>
      <sch:assert test="not(inbounds or nusw) or parent::getelementptr">9.2: inbounds/nusw appear only on getelementptr.</sch:assert>
      <sch:assert test="not(nneg) or parent::zext">9.2: nneg appears only on zext.</sch:assert>
      <sch:assert test="not(samesign) or parent::icmp">9.2: samesign appears only on icmp (a preparatory definition).</sch:assert>
      <!-- Placed as the printer writes it (printInstruction): after <output>,
           a call prefix (tail, ...) and atomic / weak / volatile. -->
      <sch:assert test="not(preceding-sibling::*[not(self::output or self::tail or self::musttail or self::notail or self::atomic or self::weak or self::volatile or self::comment)])">9.2: &lt;flag&gt; follows only &lt;output&gt;, a call prefix and atomic / weak / volatile.</sch:assert>
    </sch:rule>
    <sch:rule context="flag/*">
      <sch:let name="order" value="' fast reassoc nnan ninf nsz arcp contract afn inbounds nusw nuw nsw exact disjoint nneg samesign '"/>
      <sch:let name="prev" value="preceding-sibling::*[1]"/>
      <sch:assert test="contains($order, concat(' ', local-name(), ' '))">9.2: &lt;<sch:name/>&gt; is not an optimization flag.</sch:assert>
      <sch:assert test="not($prev) or string-length(substring-before($order, concat(' ', local-name($prev), ' '))) &lt; string-length(substring-before($order, concat(' ', local-name(), ' ')))">9.2: inside &lt;flag&gt;, &lt;<sch:name/>&gt; comes before &lt;<sch:value-of select="local-name($prev)"/>&gt; (the IR printer's order).</sch:assert>
    </sch:rule>
    <!-- Constant expressions (9.5): the instruction elements in a value slot. -->
    <sch:rule context="*[not(parent::body)][self::getelementptr or self::trunc or self::bitcast
                       or self::addrspacecast or self::inttoptr or self::ptrtoint or self::icmp
                       or self::fcmp or self::add or self::sub or self::mul or self::shl
                       or self::xor or self::extractelement or self::insertelement
                       or self::shufflevector]">
      <sch:assert test="not(output) and not(metadata) and not(attrs)">9.5: a constant expression &lt;<sch:name/>&gt; has no &lt;output&gt;, &lt;metadata&gt; or &lt;attrs&gt;.</sch:assert>
    </sch:rule>
    <sch:rule context="len[@type]">
      <sch:assert test="parent::len_info/parent::array/parent::alloca and not(preceding-sibling::len)">7.2/10.3: only the first &lt;len&gt; of an alloca carries the element-count type.</sch:assert>
    </sch:rule>
    <sch:rule context="len[@dynamic]">
      <sch:assert test="@type">7.2: a dynamic &lt;len&gt; is the element count of an alloca and has a type.</sch:assert>
    </sch:rule>
  </sch:pattern>

  <!-- ========================================================= types (5, 7) -->
  <sch:pattern id="types">
    <sch:rule context="structure/type[starts-with(., '%')]">
      <sch:assert test="key('struct', .)">5.5: <sch:value-of select="."/> is not defined by an &lt;ident_struct&gt;.</sch:assert>
    </sch:rule>
    <sch:rule context="packed_structure/type[starts-with(., '%')]">
      <sch:assert test="key('packed', .)">5.5: <sch:value-of select="."/> is not defined by an &lt;ident_packed_struct&gt;.</sch:assert>
    </sch:rule>
    <sch:rule context="ident_struct | ident_packed_struct">
      <sch:assert test="count(key('struct', name)) + count(key('packed', name)) = 1">22.1: type <sch:value-of select="name"/> is defined once.</sch:assert>
    </sch:rule>
    <sch:rule context="value_info">
      <sch:assert test="parent::array or parent::vector or parent::value_info">11.1: &lt;value_info&gt; appears in &lt;array&gt;, &lt;vector&gt; or &lt;value_info&gt;.</sch:assert>
    </sch:rule>
  </sch:pattern>

  <!-- ===================================================== globals (11) -->
  <sch:pattern id="globals">
    <sch:rule context="global">
      <sch:assert test="*[1][self::name] and *[2][self::kind]">chapter 11: &lt;global&gt; starts with &lt;name&gt; and &lt;kind&gt;.</sch:assert>
      <sch:assert test="count(key('gvname', name)) = 1">22.1: global names are unique (<sch:value-of select="name"/>).</sch:assert>
      <sch:assert test="count(attrs) = 1 and attrs/following-sibling::*[1][self::metadata]">chapter 11: &lt;attrs&gt; and &lt;metadata&gt; are output together (<sch:value-of select="name"/>).</sch:assert>
      <sch:assert test="(kind = 'alias' and not(resolver)) or (kind = 'ifunc' and not(aliasee)) or (not(aliasee) and not(resolver))">chapter 11: only an alias has &lt;aliasee&gt; and only an ifunc has &lt;resolver&gt; (<sch:value-of select="name"/>).</sch:assert>
      <sch:assert test="kind != 'alias' or aliasee">chapter 11: an alias has &lt;aliasee&gt; (<sch:value-of select="name"/>).</sch:assert>
      <sch:assert test="kind != 'ifunc' or resolver">chapter 11: an ifunc has &lt;resolver&gt; (<sch:value-of select="name"/>).</sch:assert>
      <sch:assert test="(kind != 'global' and kind != 'constant') or external or extern_weak
                        or .//*[self::value or self::value_info][not(ancestor::metadata) and not(ancestor::attrs)]">chapter 11: a global variable whose linkage is neither external nor extern_weak has an initializer (<sch:value-of select="name"/>).</sch:assert>
    </sch:rule>
  </sch:pattern>

  <!-- ==================================================== metadata (14) -->
  <sch:pattern id="metadata">
    <sch:rule context="metadata_def">
      <sch:assert test="not(@storage) or @storage = 'distinct'">14.2: the only storage keyword in textual IR is distinct.</sch:assert>
      <sch:assert test="*[1][self::name] and count(name) = 1 and count(*[not(self::name) and not(self::unparsed)]) = 1">14.2: &lt;metadata_def&gt; <sch:value-of select="name"/> has one &lt;name&gt; and one definition element.</sch:assert>
      <sch:assert test="count(key('mdnode', name)) = 1">22.1: <sch:value-of select="name"/> is defined once.</sch:assert>
    </sch:rule>
    <sch:rule context="named_metadata">
      <sch:assert test="*[1][self::name] and count(name) = 1 and count(nodes) = 1 and not(*[not(self::name) and not(self::nodes) and not(self::unparsed)])">14.1: &lt;named_metadata&gt; <sch:value-of select="name"/> has one &lt;name&gt; and one &lt;nodes&gt;.</sch:assert>
    </sch:rule>
    <sch:rule context="metadata/data/value[starts-with(., '!') and string-length(.) &gt; 1
                       and translate(substring(., 2), '0123456789', '') = '']">
      <sch:assert test="key('mdnode', .)">9.4: metadata <sch:value-of select="."/> is not defined.</sch:assert>
    </sch:rule>
    <sch:rule context="named_metadata/nodes/node[starts-with(., '!') and translate(substring(., 2), '0123456789', '') = '']">
      <sch:assert test="key('mdnode', .)">14.1: metadata <sch:value-of select="."/> is not defined.</sch:assert>
    </sch:rule>
  </sch:pattern>

  <!-- ============================================ module summary (17) -->
  <sch:pattern id="summary">
    <sch:rule context="summary">
      <sch:assert test="line[starts-with(normalize-space(.), '^')]">chapter 17: &lt;summary&gt; holds at least one module summary entry.</sch:assert>
    </sch:rule>
    <sch:rule context="summary/line">
      <sch:let name="n" value="normalize-space(substring-before(substring-after(., '^'), '='))"/>
      <sch:assert test="starts-with(normalize-space(.), ';') or (starts-with(normalize-space(.), '^') and contains(., '=') and $n != '' and translate($n, '0123456789', '') = '')">chapter 17: a &lt;line&gt; of &lt;summary&gt; is a module summary entry `^N = ...` or a comment-only line: <sch:value-of select="normalize-space(.)"/></sch:assert>
    </sch:rule>
  </sch:pattern>

  <!-- ================================================ comments (3.1) -->
  <sch:pattern id="comment-elements">
    <sch:rule context="comment">
      <sch:assert test="not(*)">3.1: &lt;comment&gt; holds only text.</sch:assert>
      <sch:assert test="not(@*[name() != 'line'])">3.1: the only attribute of &lt;comment&gt; is line.</sch:assert>
      <sch:assert test="not(ancestor::summary)">chapter 17: comments in the module summary are &lt;line&gt;s, not &lt;comment&gt;.</sch:assert>
      <sch:assert test="not(parent::header) or @line">3.1: a &lt;comment&gt; in &lt;header&gt; has a line attribute.</sch:assert>
      <sch:assert test="not(@line) or parent::header or (parent::LLVM-IRML and following-sibling::*[not(self::comment)][1][self::header])">3.1: line is only on the comments of the header lines.</sch:assert>
      <sch:assert test="not(@line) or @line = 'source_filename' or starts-with(@line, 'target_')">3.1: line names a header line: <sch:value-of select="@line"/></sch:assert>
    </sch:rule>
  </sch:pattern>

  <!-- ================================================== unparsed (18) -->
  <sch:pattern id="unparsed">
    <sch:rule context="unparsed">
      <sch:report test="true()" role="warning">chapter 18: part of the input was not mapped: <sch:value-of select="normalize-space(.)"/></sch:report>
    </sch:rule>
  </sch:pattern>

</sch:schema>
