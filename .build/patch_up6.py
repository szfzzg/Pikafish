import sys

base = "/workspace/.build/up/"
p = base + "smali/com/pikafish/xiangqi/BoardView.smali"
s = open(p, encoding="utf-8").read()

# 1) 去掉品红方块测试
old = """    const v0, -0xff01

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/16 v0, 0xff

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v5, p0, Lcom/pikafish/xiangqi/BoardView;->rect:Landroid/graphics/RectF;

    const/high16 v6, 0x41a00000    # 20.0f

    const/high16 v7, 0x437a0000    # 250.0f

    invoke-virtual {v5, v6, v6, v7, v7}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-virtual {p1, v5, v8}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

"""
assert old in s
s = s.replace(old, "", 1)

# 2) 前景色测试改为设置前景 Drawable（箭头画在前景层）
old = """    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const v1, -0xff01

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p0, v0}, Lcom/pikafish/xiangqi/BoardView;->setForeground(Landroid/graphics/drawable/Drawable;)V
"""
new = """    new-instance v0, Lcom/pikafish/xiangqi/HintDrawable;

    invoke-direct {v0, p0}, Lcom/pikafish/xiangqi/HintDrawable;-><init>(Lcom/pikafish/xiangqi/BoardView;)V

    invoke-virtual {p0, v0}, Lcom/pikafish/xiangqi/BoardView;->setForeground(Landroid/graphics/drawable/Drawable;)V
"""
assert old in s
s = s.replace(old, new, 1)

# 3) 新增 public drawHintOverlay 供前景层调用
extra = """

.method public drawHintOverlay(Landroid/graphics/Canvas;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/BoardView;->drawHint(Landroid/graphics/Canvas;)V

    return-void
.end method
"""
s = s + extra
open(p, "w", encoding="utf-8").write(s)

# 4) 新增 HintDrawable 类
hd = """.class public Lcom/pikafish/xiangqi/HintDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "HintDrawable.java"


# instance fields
.field private final view:Lcom/pikafish/xiangqi/BoardView;


# direct methods
.method public constructor <init>(Lcom/pikafish/xiangqi/BoardView;)V
    .locals 0

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    iput-object p1, p0, Lcom/pikafish/xiangqi/HintDrawable;->view:Lcom/pikafish/xiangqi/BoardView;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 1

    iget-object v0, p0, Lcom/pikafish/xiangqi/HintDrawable;->view:Lcom/pikafish/xiangqi/BoardView;

    invoke-virtual {v0, p1}, Lcom/pikafish/xiangqi/BoardView;->drawHintOverlay(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method
"""
open(base + "smali/com/pikafish/xiangqi/HintDrawable.smali", "w", encoding="utf-8").write(hd)

# 5) 版本标识
p = base + "AndroidManifest.xml"
s = open(p, encoding="utf-8").read().replace('android:label="Pikafish 象棋 h5"', 'android:label="Pikafish 象棋 h6"')
open(p, "w", encoding="utf-8").write(s)
p = base + "apktool.yml"
s = open(p, encoding="utf-8").read().replace("versionCode: 1785", "versionCode: 1786")
open(p, "w", encoding="utf-8").write(s)

print("h6 patched")
