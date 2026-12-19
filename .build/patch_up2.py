import sys, os

base = "/workspace/.build/up/"
p = base + "smali/com/pikafish/xiangqi/BoardView.smali"
s = open(p, encoding="utf-8").read()

# 1) BoardView 增加 hintLogged 字段
if "hintLogged" in s:
    sys.exit("already patched v2")
anchor = ".field private hintValid:Z"
s = s.replace(anchor, anchor + "\n\n.field private hintLogged:Z", 1)

# 2) setHintUci 末尾加 S 日志并复位 hintLogged
old = """    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/pikafish/xiangqi/BoardView;->hintValid:Z

    invoke-virtual {p0}, Lcom/pikafish/xiangqi/BoardView;->invalidate()V

    :cond_end"""
new = """    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/pikafish/xiangqi/BoardView;->hintValid:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/pikafish/xiangqi/BoardView;->hintLogged:Z

    invoke-virtual {p0}, Lcom/pikafish/xiangqi/BoardView;->invalidate()V

    const-string v0, "PKQ"

    const-string v1, "S"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_end"""
assert old in s
s = s.replace(old, new, 1)

# 3) drawHint 首次绘制日志
old = """    iget-boolean v0, p0, Lcom/pikafish/xiangqi/BoardView;->hintValid:Z

    if-eqz v0, :cond_end

    iget v0, p0, Lcom/pikafish/xiangqi/BoardView;->hintC1:I"""
new = """    iget-boolean v0, p0, Lcom/pikafish/xiangqi/BoardView;->hintValid:Z

    if-eqz v0, :cond_end

    iget-boolean v1, p0, Lcom/pikafish/xiangqi/BoardView;->hintLogged:Z

    if-eqz v1, :skip_log

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/pikafish/xiangqi/BoardView;->hintLogged:Z

    const-string v1, "PKQ"

    const-string v2, "D"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :skip_log
    iget v0, p0, Lcom/pikafish/xiangqi/BoardView;->hintC1:I"""
assert old in s
s = s.replace(old, new, 1)
open(p, "w", encoding="utf-8").write(s)

# 4) 新增 HintListener 类
hl = """.class public Lcom/pikafish/xiangqi/HintListener;
.super Ljava/lang/Object;
.source "HintListener.java"

# interfaces
.implements Lcom/pikafish/xiangqi/UciEngine$AnalysisListener;


# instance fields
.field private final view:Lcom/pikafish/xiangqi/BoardView;


# direct methods
.method public constructor <init>(Lcom/pikafish/xiangqi/BoardView;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/pikafish/xiangqi/HintListener;->view:Lcom/pikafish/xiangqi/BoardView;

    return-void
.end method


# virtual methods
.method public onDone(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/pikafish/xiangqi/UciEngine$Info;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public onInfo(Lcom/pikafish/xiangqi/UciEngine$Info;)V
    .locals 2

    if-eqz p1, :cond_end

    iget-object v0, p1, Lcom/pikafish/xiangqi/UciEngine$Info;->pv:Ljava/lang/String;

    if-eqz v0, :cond_end

    iget-object v1, p0, Lcom/pikafish/xiangqi/HintListener;->view:Lcom/pikafish/xiangqi/BoardView;

    invoke-virtual {v1, v0}, Lcom/pikafish/xiangqi/BoardView;->setHintUci(Ljava/lang/String;)V

    :cond_end
    return-void
.end method
"""
open(base + "smali/com/pikafish/xiangqi/HintListener.smali", "w", encoding="utf-8").write(hl)

# 5) MainActivity: hintFen 字段 + hintTick 方法
p = base + "smali/com/pikafish/xiangqi/MainActivity.smali"
s = open(p, encoding="utf-8").read()

anchor = ".field public boardView:Lcom/pikafish/xiangqi/BoardView;"
assert anchor in s
s = s.replace(anchor, anchor + "\n\n.field private hintFen:Ljava/lang/String;", 1)

tick = """

.method public final hintTick()V
    .locals 6

    const-string v0, "PKQ"

    const-string v1, "T"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->importing:Z

    if-nez v0, :cond_end

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->busy:Z

    if-nez v0, :cond_end

    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    if-nez v0, :cond_end

    invoke-virtual {v0}, Lcom/pikafish/xiangqi/Board;->fen()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/pikafish/xiangqi/MainActivity;->hintFen:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_go

    return-void

    :cond_go
    iput-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->hintFen:Ljava/lang/String;

    const/16 v2, 0x72

    invoke-direct {p0, v2}, Lcom/pikafish/xiangqi/MainActivity;->isReady(C)Z

    move-result v3

    if-nez v3, :cond_ready

    const/16 v2, 0x72

    invoke-direct {p0, v2}, Lcom/pikafish/xiangqi/MainActivity;->startEngine(C)V

    return-void

    :cond_ready
    const/16 v2, 0x72

    invoke-direct {p0, v2}, Lcom/pikafish/xiangqi/MainActivity;->engineFor(C)Lcom/pikafish/xiangqi/UciEngine;

    move-result-object v3

    if-nez v3, :cond_end

    new-instance v4, Lcom/pikafish/xiangqi/HintListener;

    iget-object v5, p0, Lcom/pikafish/xiangqi/MainActivity;->boardView:Lcom/pikafish/xiangqi/BoardView;

    invoke-direct {v4, v5}, Lcom/pikafish/xiangqi/HintListener;-><init>(Lcom/pikafish/xiangqi/BoardView;)V

    const/16 v5, 0x258

    const/4 v0, 0x1

    invoke-virtual {v3, v1, v5, v0, v4}, Lcom/pikafish/xiangqi/UciEngine;->analyze(Ljava/lang/String;IILcom/pikafish/xiangqi/UciEngine$AnalysisListener;)V

    :cond_end
    return-void
.end method
"""
s = s + tick

# 6) updateBoard 末尾调用 hintTick
old = """    invoke-virtual/range {v0 .. v5}, Lcom/pikafish/xiangqi/BoardView;->setState(Lcom/pikafish/xiangqi/Board;IILjava/util/List;Lcom/pikafish/xiangqi/Board$Move;)V

    return-void
.end method"""
new = """    invoke-virtual/range {v0 .. v5}, Lcom/pikafish/xiangqi/BoardView;->setState(Lcom/pikafish/xiangqi/Board;IILjava/util/List;Lcom/pikafish/xiangqi/Board$Move;)V

    invoke-virtual {p0}, Lcom/pikafish/xiangqi/MainActivity;->hintTick()V

    return-void
.end method"""
assert old in s
s = s.replace(old, new, 1)
open(p, "w", encoding="utf-8").write(s)

# 7) 引擎就绪后也触发一次
p = base + "smali/com/pikafish/xiangqi/MainActivity$4.smali"
s = open(p, encoding="utf-8").read()
old = """    invoke-static {v0}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mmaybeStartEngineTurn(Lcom/pikafish/xiangqi/MainActivity;)V

    return-void"""
new = """    invoke-static {v0}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mmaybeStartEngineTurn(Lcom/pikafish/xiangqi/MainActivity;)V

    invoke-virtual {v0}, Lcom/pikafish/xiangqi/MainActivity;->hintTick()V

    return-void"""
assert old in s
s = s.replace(old, new, 1)
open(p, "w", encoding="utf-8").write(s)

print("v2 patched")
