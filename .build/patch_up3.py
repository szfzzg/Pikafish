import sys

base = "/workspace/.build/up/"
p = base + "smali/com/pikafish/xiangqi/BoardView.smali"
s = open(p, encoding="utf-8").read()

# 1) 修正 D 日志判断（反了）：hintLogged != 0 才跳过
old = """    iget-boolean v1, p0, Lcom/pikafish/xiangqi/BoardView;->hintLogged:Z

    if-eqz v1, :skip_log
"""
new = """    iget-boolean v1, p0, Lcom/pikafish/xiangqi/BoardView;->hintLogged:Z

    if-nez v1, :skip_log
"""
assert old in s
s = s.replace(old, new, 1)

# 2) 用带坐标的日志替换原来的 D 日志
old = """    const-string v1, "PKQ"

    const-string v2, "D"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :skip_log"""
new = """    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "D "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/pikafish/xiangqi/BoardView;->hintC1:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/pikafish/xiangqi/BoardView;->hintR1:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ">"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/pikafish/xiangqi/BoardView;->hintC2:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/pikafish/xiangqi/BoardView;->hintR2:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " c="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " l="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/pikafish/xiangqi/BoardView;->left:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " t="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/pikafish/xiangqi/BoardView;->top:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PKQ"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :skip_log"""
assert old in s
s = s.replace(old, new, 1)

# 3) 去掉 setState 里的清空提示（怀疑它在绘制前把状态清掉）
old = """    .line 66
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/pikafish/xiangqi/BoardView;->hintValid:Z

    invoke-virtual {p0}, Lcom/pikafish/xiangqi/BoardView;->invalidate()V

    return-void
.end method"""
new = """    .line 66
    invoke-virtual {p0}, Lcom/pikafish/xiangqi/BoardView;->invalidate()V

    return-void
.end method"""
assert old in s
s = s.replace(old, new, 1)

open(p, "w", encoding="utf-8").write(s)
print("v3 patched")
