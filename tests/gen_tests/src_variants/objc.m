@interface Root { int ivar; } + (id)alloc; - (int)val; @end
@implementation Root + (id)alloc { return 0; } - (int)val { return ivar; } @end
int callv(Root *r) { return [r val]; }
