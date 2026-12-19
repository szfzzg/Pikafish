.class public final Lcom/pikafish/xiangqi/SkinSettings;
.super Ljava/lang/Object;
.source "SkinSettings.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addRow(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 8

    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->sync()V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v1, "\u81ea\u5b9a\u4e49\u76ae\u80a4\uff08\u591a\u5957\uff09"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const v1, -0xa4c5e2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v1, "\u6bcf\u5957\u56fe\u653e\u4e00\u4e2a\u6587\u4ef6\u5939\uff1a\u5185\u90e8\u5b58\u50a8/Pikafish/skin/\u5957\u540d/\uff08Pikafish/skins/\u5957\u540d/ \u4e5f\u8ba4\uff09\u3002\u6bcf\u5957 16 \u5f20\uff1aboard\u3001back \u548c rk ra rb rn rr rc rp bk ba bb bn br bc bp\uff0c\u540e\u7f00 .png/.webp/.jpg\u3002\u6709 board.png \u7684\u6587\u4ef6\u5939\u624d\u4f1a\u51fa\u73b0\u5728\u5217\u8868\u4e2d\u3002\u70b9\u300c\u9009\u62e9\u81ea\u5b9a\u4e49\u76ae\u80a4\u300d\u4f1a\u5f39\u51fa\u8fd9\u4e9b\u6587\u4ef6\u5939\uff0c\u76f4\u63a5\u70b9\u60f3\u7528\u7684\u90a3\u5957\u3002\u5fc5\u987b\u5148\u7ed9\u300c\u5b58\u50a8\u300d\u6743\u9650\u3002"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const v1, -0x94a4b6

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->status()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {v0}, Lcom/pikafish/xiangqi/CustomSkin;->bindStatus(Landroid/widget/TextView;)V

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const v1, -0x94a4b6

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v1, "\u9009\u62e9\u81ea\u5b9a\u4e49\u76ae\u80a4\uff08\u5217\u8868\uff09"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    new-instance v1, Lcom/pikafish/xiangqi/SkinCycleClick;

    invoke-direct {v1}, Lcom/pikafish/xiangqi/SkinCycleClick;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v1, "\u9009\u62e9\u76ae\u80a4\u56fe\u7247\uff08\u5171 16 \u5f20\uff09"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    new-instance v1, Lcom/pikafish/xiangqi/SkinClick;

    invoke-direct {v1}, Lcom/pikafish/xiangqi/SkinClick;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v1, "\u7528\u5185\u7f6e\u68cb\u5b50 / \u68cb\u76d8 / \u80cc\u666f"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    new-instance v1, Lcom/pikafish/xiangqi/SkinBuiltinClick;

    invoke-direct {v1}, Lcom/pikafish/xiangqi/SkinBuiltinClick;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v1, "\u5b58\u50a8\u6743\u9650\u8bbe\u7f6e\uff08\u624b\u52a8\u5f00\u542f\u300c\u5b58\u50a8\u300d\uff09"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    new-instance v1, Lcom/pikafish/xiangqi/PermClick;

    invoke-direct {v1}, Lcom/pikafish/xiangqi/PermClick;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method
