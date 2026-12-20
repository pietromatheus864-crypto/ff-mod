#import <UIKit/UIKit.h>
#import "Config.h"

@interface FFMenuViewController : UIViewController
@property (nonatomic, strong) UIView *panel;
@property (nonatomic, strong) UIScrollView *scroll;
@property (nonatomic, strong) UIStackView *stack;
@property (nonatomic, strong) UIButton *fab;
@end

@implementation FFMenuViewController

- (UIColor *)bg { return [UIColor colorWithRed:0.04 green:0.04 blue:0.05 alpha:0.96]; }
- (UIColor *)card { return [UIColor colorWithRed:0.08 green:0.08 blue:0.09 alpha:1.0]; }
- (UIColor *)accent { return [UIColor colorWithRed:0.85 green:0.02 blue:0.16 alpha:1.0]; }

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor clearColor];
    [self buildFAB];
    [self buildPanel];
    [self reloadMenu];
}

- (void)buildFAB {
    self.fab = [UIButton buttonWithType:UIButtonTypeSystem];
    self.fab.frame = CGRectMake(20, 120, 56, 56);
    self.fab.backgroundColor = self.accent;
    self.fab.layer.cornerRadius = 28;
    [self.fab setTitle:@"FF" forState:UIControlStateNormal];
    [self.fab setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    [self.fab addTarget:self action:@selector(toggleMenu) forControlEvents:UIControlEventTouchUpInside];
    UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(moveFab:)];
    [self.fab addGestureRecognizer:pan];
    [self.view addSubview:self.fab];
}

- (void)moveFab:(UIPanGestureRecognizer *)p {
    CGPoint t = [p locationInView:self.view];
    self.fab.center = t;
}

- (void)buildPanel {
    CGFloat w = 320;
    CGFloat h = MIN(self.view.bounds.size.height - 80, 560);
    self.panel = [[UIView alloc] initWithFrame:CGRectMake(90, 60, w, h)];
    self.panel.backgroundColor = self.bg;
    self.panel.layer.cornerRadius = 14;
    self.panel.layer.borderWidth = 1;
    self.panel.layer.borderColor = self.accent.CGColor;
    self.panel.clipsToBounds = YES;
    [self.view addSubview:self.panel];

    UILabel *title = [[UILabel alloc] initWithFrame:CGRectMake(16, 12, 200, 24)];
    title.text = @"PAINEL FF v1";
    title.textColor = UIColor.whiteColor;
    title.font = [UIFont boldSystemFontOfSize:18];
    [self.panel addSubview:title];

    UIButton *panic = [UIButton buttonWithType:UIButtonTypeSystem];
    panic.frame = CGRectMake(16, h - 52, w - 32, 40);
    panic.backgroundColor = self.accent;
    panic.layer.cornerRadius = 8;
    [panic setTitle:@"PANIC / DESLIGAR TUDO" forState:UIControlStateNormal];
    [panic setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    [panic addTarget:self action:@selector(onPanic) forControlEvents:UIControlEventTouchUpInside];
    [self.panel addSubview:panic];

    self.scroll = [[UIScrollView alloc] initWithFrame:CGRectMake(0, 44, w, h - 104)];
    [self.panel addSubview:self.scroll];

    self.stack = [[UIStackView alloc] initWithFrame:CGRectMake(12, 0, w - 24, 10)];
    self.stack.axis = UILayoutConstraintAxisVertical;
    self.stack.spacing = 8;
    [self.scroll addSubview:self.stack];
}

- (void)toggleMenu {
    g_cfg.menu_open = !g_cfg.menu_open;
    self.panel.hidden = !g_cfg.menu_open;
}

- (void)onPanic {
    PanicDisableAll();
    // TODO: chamar rotina de bypass/restore real
    [self reloadMenu];
}

- (void)reloadMenu {
    for (UIView *v in self.stack.arrangedSubviews) { [self.stack removeArrangedSubview:v]; [v removeFromSuperview]; }
    [self addSection:@"VISUALS"];
    [self addSwitch:@"ESP" value:g_cfg.esp key:@"esp"];
    [self addSwitch:@"Caixas" value:g_cfg.esp_boxes key:@"esp_boxes"];
    [self addSwitch:@"Esqueleto" value:g_cfg.esp_skeleton key:@"esp_skeleton"];
    [self addSwitch:@"Linhas" value:g_cfg.esp_snaplines key:@"esp_snaplines"];
    [self addSwitch:@"Nomes" value:g_cfg.esp_names key:@"esp_names"];
    [self addSwitch:@"Vida" value:g_cfg.esp_health key:@"esp_health"];
    [self addSwitch:@"Distancia" value:g_cfg.esp_distance key:@"esp_distance"];

    [self addSection:@"AIM"];
    [self addSwitch:@"Aimbot" value:g_cfg.aimbot key:@"aimbot"];
    [self addSwitch:@"Silent Aim" value:g_cfg.silent_aim key:@"silent_aim"];
    [self addSwitch:@"Mostrar FOV" value:g_cfg.show_fov key:@"show_fov"];
    [self addSwitch:@"Team Check" value:g_cfg.team_check key:@"team_check"];
    [self addSwitch:@"So Visiveis" value:g_cfg.visible_only key:@"visible_only"];

    [self addSection:@"MISC"];
    [self addSwitch:@"Triggerbot" value:g_cfg.triggerbot key:@"triggerbot"];
    [self addSwitch:@"Spinbot" value:g_cfg.spinbot key:@"spinbot"];
    [self addSwitch:@"No Recoil" value:g_cfg.no_recoil key:@"no_recoil"];
    [self addSwitch:@"Radar" value:g_cfg.radar key:@"radar"];
    [self addSwitch:@"Crosshair" value:g_cfg.crosshair key:@"crosshair"];

    [self addSection:@"BYPASS"];
    [self addSwitch:@"Bypass (auto oculta arquivos)" value:g_cfg.bypass key:@"bypass"];

    CGFloat y = 0;
    for (UIView *v in self.stack.arrangedSubviews) { (void)v; y += 44; }
    self.scroll.contentSize = CGSizeMake(self.scroll.bounds.size.width, y + 20);
    self.stack.frame = CGRectMake(12, 0, self.scroll.bounds.size.width - 24, y);
}

- (void)addSection:(NSString *)name {
    UILabel *l = [[UILabel alloc] initWithFrame:CGRectMake(0,0,200,28)];
    l.text = name;
    l.textColor = self.accent;
    l.font = [UIFont boldSystemFontOfSize:13];
    [self.stack addArrangedSubview:l];
    [l.heightAnchor constraintEqualToConstant:28].active = YES;
}

- (void)addSwitch:(NSString *)label value:(BOOL)value key:(NSString *)key {
    UIView *row = [[UIView alloc] initWithFrame:CGRectMake(0,0,280,40)];
    row.backgroundColor = self.card;
    row.layer.cornerRadius = 8;
    UILabel *l = [[UILabel alloc] initWithFrame:CGRectMake(12, 8, 180, 24)];
    l.text = label;
    l.textColor = UIColor.whiteColor;
    l.font = [UIFont systemFontOfSize:14];
    [row addSubview:l];
    UISwitch *sw = [[UISwitch alloc] initWithFrame:CGRectMake(220, 5, 51, 31)];
    sw.on = value;
    sw.onTintColor = self.accent;
    sw.accessibilityLabel = key;
    [sw addTarget:self action:@selector(onSwitch:) forControlEvents:UIControlEventValueChanged];
    [row addSubview:sw];
    [self.stack addArrangedSubview:row];
    [row.heightAnchor constraintEqualToConstant:40].active = YES;
}

- (void)onSwitch:(UISwitch *)sw {
    NSString *k = sw.accessibilityLabel;
    bool v = sw.isOn;
    if ([k isEqualToString:@"esp"]) g_cfg.esp = v;
    else if ([k isEqualToString:@"esp_boxes"]) g_cfg.esp_boxes = v;
    else if ([k isEqualToString:@"esp_skeleton"]) g_cfg.esp_skeleton = v;
    else if ([k isEqualToString:@"esp_snaplines"]) g_cfg.esp_snaplines = v;
    else if ([k isEqualToString:@"esp_names"]) g_cfg.esp_names = v;
    else if ([k isEqualToString:@"esp_health"]) g_cfg.esp_health = v;
    else if ([k isEqualToString:@"esp_distance"]) g_cfg.esp_distance = v;
    else if ([k isEqualToString:@"aimbot"]) g_cfg.aimbot = v;
    else if ([k isEqualToString:@"silent_aim"]) g_cfg.silent_aim = v;
    else if ([k isEqualToString:@"show_fov"]) g_cfg.show_fov = v;
    else if ([k isEqualToString:@"team_check"]) g_cfg.team_check = v;
    else if ([k isEqualToString:@"visible_only"]) g_cfg.visible_only = v;
    else if ([k isEqualToString:@"triggerbot"]) g_cfg.triggerbot = v;
    else if ([k isEqualToString:@"spinbot"]) g_cfg.spinbot = v;
    else if ([k isEqualToString:@"no_recoil"]) g_cfg.no_recoil = v;
    else if ([k isEqualToString:@"radar"]) g_cfg.radar = v;
    else if ([k isEqualToString:@"crosshair"]) g_cfg.crosshair = v;
    else if ([k isEqualToString:@"bypass"]) {
        g_cfg.bypass = v;
        if (v && g_cfg.bypass_auto_hide_injected) {
            // TODO: HideInjectedFiles();
        } else {
            // TODO: RestoreInjectedFilesVisibility();
        }
    }
}

@end

static FFMenuViewController *g_menu = nil;

__attribute__((constructor))
static void ShowMenuAfterLaunch() {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        UIWindow *keyWindow = nil;
        for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
            if (scene.activationState == UISceneActivationStateForegroundActive && [scene isKindOfClass:[UIWindowScene class]]) {
                UIWindowScene *ws = (UIWindowScene *)scene;
                for (UIWindow *w in ws.windows) { if (w.isKeyWindow) { keyWindow = w; break; } }
            }
            if (keyWindow) break;
        }
        if (!keyWindow) return;
        g_menu = [FFMenuViewController new];
        g_menu.view.frame = keyWindow.bounds;
        [keyWindow addSubview:g_menu.view];
        [keyWindow.rootViewController addChildViewController:g_menu];
    });
}
