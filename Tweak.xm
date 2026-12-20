#import <UIKit/UIKit.h>

@interface SBFLockScreenDateView : UIView
- (void)layoutSubviews;
@end

%hook SBFLockScreenDateView

- (void)layoutSubviews {
    %orig;
    
    // Шукаємо лейбл із часом всередині блоку дати на LockScreen
    for (UIView *subview in self.subviews) {
        if ([subview isKindOfClass:[UILabel class]]) {
            UILabel *label = (UILabel *)subview;
            // Час має великий шрифт (більше 40pt), дата — менший
            if (label.font.pointSize > 40.0) {
                // Розтягуємо годинник по висоті (1.45 — приблизно як на iOS 26)
                label.transform = CGAffineTransformMakeScale(1.0, 1.45);
                
                // Трохи піднімаємо, щоб не наліз на дату
                CGRect frame = label.frame;
                frame.origin.y = 5;
                label.frame = frame;
            }
        }
    }
}

%end
