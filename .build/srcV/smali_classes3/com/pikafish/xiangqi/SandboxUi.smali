.class public final Lcom/pikafish/xiangqi/SandboxUi;
.super Ljava/lang/Object;
.source "SandboxUi.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addBtn(Landroid/widget/LinearLayout;Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;I)V
    .locals 6

    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/4 v1, 0x2

    const/high16 v2, 0x41300000    # 11.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const v1, -0x74a1cc

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Lcom/pikafish/xiangqi/SandboxEditorListener;

    invoke-direct {v1, p1, p3}, Lcom/pikafish/xiangqi/SandboxEditorListener;-><init>(Lcom/pikafish/xiangqi/MainActivity;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public static buildEditor(Lcom/pikafish/xiangqi/MainActivity;)Landroid/widget/LinearLayout;
    .locals 9

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {p0}, Lcom/pikafish/xiangqi/SandboxUi;->makeRow(Lcom/pikafish/xiangqi/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v2, "\u7ea2\u65b9\u5148\u624b"

    const/16 v3, 0xe

    invoke-static {v1, p0, v2, v3}, Lcom/pikafish/xiangqi/SandboxUi;->addBtn(Landroid/widget/LinearLayout;Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;I)V

    const-string v2, "\u9ed1\u65b9\u5148\u624b"

    const/16 v3, 0xf

    invoke-static {v1, p0, v2, v3}, Lcom/pikafish/xiangqi/SandboxUi;->addBtn(Landroid/widget/LinearLayout;Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;I)V

    const-string v2, "\u53d6\u6d88"

    const/16 v3, 0x10

    invoke-static {v1, p0, v2, v3}, Lcom/pikafish/xiangqi/SandboxUi;->addBtn(Landroid/widget/LinearLayout;Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;I)V

    const-string v2, "\u786e\u5b9a"

    const/16 v3, 0x11

    invoke-static {v1, p0, v2, v3}, Lcom/pikafish/xiangqi/SandboxUi;->addBtn(Landroid/widget/LinearLayout;Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0}, Lcom/pikafish/xiangqi/SandboxUi;->makeRow(Lcom/pikafish/xiangqi/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v2, "\u7ea2\u4ed5"

    const/16 v3, 0x0

    invoke-static {v1, p0, v2, v3}, Lcom/pikafish/xiangqi/SandboxUi;->addBtn(Landroid/widget/LinearLayout;Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;I)V

    const-string v2, "\u7ea2\u76f8"

    const/16 v3, 0x1

    invoke-static {v1, p0, v2, v3}, Lcom/pikafish/xiangqi/SandboxUi;->addBtn(Landroid/widget/LinearLayout;Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;I)V

    const-string v2, "\u7ea2\u70ae"

    const/16 v3, 0x2

    invoke-static {v1, p0, v2, v3}, Lcom/pikafish/xiangqi/SandboxUi;->addBtn(Landroid/widget/LinearLayout;Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;I)V

    const-string v2, "\u7ea2\u5e05"

    const/16 v3, 0x3

    invoke-static {v1, p0, v2, v3}, Lcom/pikafish/xiangqi/SandboxUi;->addBtn(Landroid/widget/LinearLayout;Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;I)V

    const-string v2, "\u7ea2\u9a6c"

    const/16 v3, 0x4

    invoke-static {v1, p0, v2, v3}, Lcom/pikafish/xiangqi/SandboxUi;->addBtn(Landroid/widget/LinearLayout;Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;I)V

    const-string v2, "\u7ea2\u5175"

    const/16 v3, 0x5

    invoke-static {v1, p0, v2, v3}, Lcom/pikafish/xiangqi/SandboxUi;->addBtn(Landroid/widget/LinearLayout;Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;I)V

    const-string v2, "\u7ea2\u8f66"

    const/16 v3, 0x6

    invoke-static {v1, p0, v2, v3}, Lcom/pikafish/xiangqi/SandboxUi;->addBtn(Landroid/widget/LinearLayout;Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0}, Lcom/pikafish/xiangqi/SandboxUi;->makeRow(Lcom/pikafish/xiangqi/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v2, "\u9ed1\u58eb"

    const/16 v3, 0x7

    invoke-static {v1, p0, v2, v3}, Lcom/pikafish/xiangqi/SandboxUi;->addBtn(Landroid/widget/LinearLayout;Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;I)V

    const-string v2, "\u9ed1\u8c61"

    const/16 v3, 0x8

    invoke-static {v1, p0, v2, v3}, Lcom/pikafish/xiangqi/SandboxUi;->addBtn(Landroid/widget/LinearLayout;Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;I)V

    const-string v2, "\u9ed1\u70ae"

    const/16 v3, 0x9

    invoke-static {v1, p0, v2, v3}, Lcom/pikafish/xiangqi/SandboxUi;->addBtn(Landroid/widget/LinearLayout;Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;I)V

    const-string v2, "\u9ed1\u5c06"

    const/16 v3, 0xa

    invoke-static {v1, p0, v2, v3}, Lcom/pikafish/xiangqi/SandboxUi;->addBtn(Landroid/widget/LinearLayout;Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;I)V

    const-string v2, "\u9ed1\u9a6c"

    const/16 v3, 0xb

    invoke-static {v1, p0, v2, v3}, Lcom/pikafish/xiangqi/SandboxUi;->addBtn(Landroid/widget/LinearLayout;Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;I)V

    const-string v2, "\u9ed1\u5352"

    const/16 v3, 0xc

    invoke-static {v1, p0, v2, v3}, Lcom/pikafish/xiangqi/SandboxUi;->addBtn(Landroid/widget/LinearLayout;Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;I)V

    const-string v2, "\u9ed1\u8f66"

    const/16 v3, 0xd

    invoke-static {v1, p0, v2, v3}, Lcom/pikafish/xiangqi/SandboxUi;->addBtn(Landroid/widget/LinearLayout;Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v2, p0, Lcom/pikafish/xiangqi/MainActivity;->sandboxButton:Landroid/widget/Button;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-eqz v2, :cond_0

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    if-eqz v3, :cond_0

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v4

    if-ltz v4, :cond_0

    add-int/lit8 v4, v4, 0x1

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-object v0
.end method

.method public static hideEditor(Lcom/pikafish/xiangqi/MainActivity;)V
    .locals 2

    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sandboxPanel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public static makeRow(Lcom/pikafish/xiangqi/MainActivity;)Landroid/widget/LinearLayout;
    .locals 2

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method public static setup(Lcom/pikafish/xiangqi/MainActivity;Landroid/widget/LinearLayout;)V
    .locals 4

    invoke-virtual {p0}, Lcom/pikafish/xiangqi/MainActivity;->makeSandboxButton()Landroid/widget/Button;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    const/4 v3, 0x1

    if-lt v2, v3, :cond_1

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(Landroid/widget/LinearLayout$LayoutParams;)V

    goto :goto_0

    :cond_1
    const/4 v2, -0x1

    const/4 v3, -0x1

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    :goto_0
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Lcom/pikafish/xiangqi/SandboxButtonListener;

    invoke-direct {v2, p0}, Lcom/pikafish/xiangqi/SandboxButtonListener;-><init>(Lcom/pikafish/xiangqi/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method public static showEditor(Lcom/pikafish/xiangqi/MainActivity;)V
    .locals 3

    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sandboxPanel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/pikafish/xiangqi/SandboxUi;->buildEditor(Lcom/pikafish/xiangqi/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sandboxPanel:Landroid/widget/LinearLayout;

    :cond_0
    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    return-void
.end method
