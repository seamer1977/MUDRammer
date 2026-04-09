//
//  SSTextTableView.h
//  Mudrammer
//
//  Created by Jonathan Hersh on 10/22/12.
//  Copyright (c) 2012 Jonathan Hersh. All rights reserved.
//

@import UIKit;

@interface SSTextTableView : UITableView <UIScrollViewAccessibilityDelegate>

// Default initializer (uses UITableViewStylePlain).
- (instancetype)initWithFrame:(CGRect)frame;

- (instancetype)initWithFrame:(CGRect)frame style:(UITableViewStyle)style NS_DESIGNATED_INITIALIZER;
- (instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;

// Scrolling to bottom
- (void) scrollToBottom;
@property (nonatomic, getter=isNearBottom, readonly) BOOL nearBottom;

// Approx char size
@property (nonatomic, readonly) CGSize charSize;

@end
