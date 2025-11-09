# 使用 SSH 推送到 GitHub（推荐方案）

## 🔐 为什么选择 SSH？

- ✅ 更安全
- ✅ 不需要每次输入密码/Token
- ✅ 一次配置，永久使用

---

## 📋 完整配置步骤

### 第一步：检查是否已有 SSH 密钥

```bash
ls -al ~/.ssh
```

如果看到 `id_rsa.pub` 或 `id_ed25519.pub`，说明已有密钥，跳到第三步。

---

### 第二步：生成新的 SSH 密钥

```bash
ssh-keygen -t ed25519 -C "your_email@example.com"
```

**提示说明：**
- 提示保存位置：直接按回车（使用默认）
- 提示输入密码：按回车（不设密码）或输入密码
- 再次确认密码：按回车或再次输入

---

### 第三步：复制公钥

```bash
# macOS
cat ~/.ssh/id_ed25519.pub | pbcopy

# 或者手动查看并复制
cat ~/.ssh/id_ed25519.pub
```

会显示类似这样的内容（全部复制）：
```
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAI... your_email@example.com
```

---

### 第四步：添加到 GitHub

1. **访问 SSH 设置页面**
   [https://github.com/settings/keys](https://github.com/settings/keys)

2. **点击 "New SSH key"**

3. **填写信息**
   - Title: `MacBook` 或 `工作电脑`
   - Key type: `Authentication Key`
   - Key: 粘贴刚才复制的公钥

4. **点击 "Add SSH key"**

---

### 第五步：测试 SSH 连接

```bash
ssh -T git@github.com
```

如果看到：
```
Hi loyalyonggang! You've successfully authenticated...
```
说明配置成功！

---

### 第六步：修改远程仓库地址为 SSH

```bash
cd /Users/xzgg/Documents/Cursor/haerbin
git remote set-url origin git@github.com:loyalyonggang/haerbin01.git
```

---

### 第七步：推送到 GitHub

```bash
git push -u origin main
```

**不需要输入任何密码，直接推送成功！** ✅

---

## 🎯 快速命令汇总

如果您已经配置好 SSH，只需执行：

```bash
cd /Users/xzgg/Documents/Cursor/haerbin
git remote set-url origin git@github.com:loyalyonggang/haerbin01.git
git push -u origin main
```

---

## ❓ 常见问题

### 问题 1：ssh-keygen 命令不存在

**解决方案：**
SSH 应该已安装在 macOS 上。如果没有，请更新系统或使用 HTTPS 方式。

---

### 问题 2：推送时提示 "Permission denied (publickey)"

**原因：** SSH 密钥未正确添加到 GitHub

**解决方案：**
1. 确认公钥已添加到 GitHub：[https://github.com/settings/keys](https://github.com/settings/keys)
2. 测试连接：`ssh -T git@github.com`
3. 如果还是失败，重新生成密钥并添加

---

### 问题 3：首次连接提示 "authenticity of host"

```
The authenticity of host 'github.com (IP)' can't be established.
Are you sure you want to continue connecting (yes/no)?
```

**输入 `yes` 并按回车即可。**

---

## 🆚 HTTPS vs SSH 对比

| 特性 | HTTPS | SSH |
|------|-------|-----|
| 安全性 | 需要 Token | 密钥对，更安全 |
| 配置难度 | 简单 | 稍复杂 |
| 使用便利性 | 需要输入 Token | 一次配置，永久使用 |
| 推荐场景 | 临时使用 | 长期开发 |

---

## ✅ 配置成功标志

- ✅ `ssh -T git@github.com` 显示欢迎信息
- ✅ `git remote -v` 显示 `git@github.com:...`
- ✅ `git push` 无需输入密码直接推送

---

## 📚 参考文档

- [GitHub SSH 官方文档](https://docs.github.com/en/authentication/connecting-to-github-with-ssh)
- [生成 SSH 密钥](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent)

---

配置完成后，以后所有 Git 操作都不需要输入密码了！🎉

