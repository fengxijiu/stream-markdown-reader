# LaTeX 数学公式测试

这是一个测试 Markdown 文件，用于验证 LaTeX 数学公式的渲染效果。

## 行内公式

爱因斯坦质能方程：$E = mc^2$

二次方程求根公式：$x = \frac{-b \pm \sqrt{b^2 - 4ac}}{2a}$

圆的面积公式：$A = \pi r^2$

欧拉公式：$e^{i\pi} + 1 = 0$

勾股定理：$a^2 + b^2 = c^2$

## 块级公式

高斯积分：

$$
\int_{-\infty}^{\infty} e^{-x^2} dx = \sqrt{\pi}
$$

傅里叶变换：

$$
F(\omega) = \int_{-\infty}^{\infty} f(t) e^{-i\omega t} dt
$$

泰勒展开：

$$
f(x) = \sum_{n=0}^{\infty} \frac{f^{(n)}(a)}{n!}(x-a)^n
$$

矩阵表示：

$$
\mathbf{A} = \begin{pmatrix}
a_{11} & a_{12} & a_{13} \\
a_{21} & a_{22} & a_{23} \\
a_{31} & a_{32} & a_{33}
\end{pmatrix}
$$

分段函数：

$$
f(x) = \begin{cases}
x^2 & \text{if } x \geq 0 \\
-x^2 & \text{if } x < 0
\end{cases}
$$

麦克斯韦方程组（微分形式）：

$$
\begin{aligned}
\nabla \cdot \mathbf{E} &= \frac{\rho}{\varepsilon_0} \\
\nabla \cdot \mathbf{B} &= 0 \\
\nabla \times \mathbf{E} &= -\frac{\partial \mathbf{B}}{\partial t} \\
\nabla \times \mathbf{B} &= \mu_0 \mathbf{J} + \mu_0 \varepsilon_0 \frac{\partial \mathbf{E}}{\partial t}
\end{aligned}
$$

薛定谔方程：

$$
i\hbar \frac{\partial}{\partial t} \Psi(\mathbf{r}, t) = \hat{H} \Psi(\mathbf{r}, t)
$$

贝叶斯定理：

$$
P(A|B) = \frac{P(B|A) P(A)}{P(B)}
$$

## 复杂公式示例

神经网络的前向传播：

$$
z^{[l]} = W^{[l]} a^{[l-1]} + b^{[l]}
$$

$$
a^{[l]} = g^{[l]}(z^{[l]})
$$

反向传播梯度计算：

$$
\frac{\partial L}{\partial W^{[l]}} = \frac{\partial L}{\partial z^{[l]}} \cdot a^{[l-1]T}
$$

注意力机制（Attention）：

$$
\text{Attention}(Q, K, V) = \text{softmax}\left(\frac{QK^T}{\sqrt{d_k}}\right)V
$$

交叉熵损失函数：

$$
L = -\sum_{i=1}^{C} y_i \log(\hat{y}_i)
$$

## 希腊字母和特殊符号

| 符号 | LaTeX | 符号 | LaTeX |
|------|-------|------|-------|
| $\alpha$ | \alpha | $\beta$ | \beta |
| $\gamma$ | \gamma | $\delta$ | \delta |
| $\epsilon$ | \epsilon | $\zeta$ | \zeta |
| $\eta$ | \eta | $\theta$ | \theta |
| $\lambda$ | \lambda | $\mu$ | \mu |
| $\pi$ | \pi | $\sigma$ | \sigma |
| $\phi$ | \phi | $\omega$ | \omega |
| $\infty$ | \infty | $\partial$ | \partial |
| $\nabla$ | \nabla | $\forall$ | \forall |
| $\exists$ | \exists | $\in$ | \in |

## 使用说明

本项目支持以下 LaTeX 语法：

- 行内公式：使用单个 `$` 包裹，例如 `$E=mc^2$`
- 块级公式：使用双 `$$` 包裹，例如 `$$\int_a^b f(x)dx$$`
- 也支持 `\(...\)` 和 `\[...\]` 语法

## 代码块测试

以下代码块不应被解析为公式：

```python
# 这里的 $ 符号不应该被渲染
price = 100  # $100
formula = "$E = mc^2$"
```

```javascript
const message = "Price: $50";
const equation = `$$\\sum_{i=1}^{n} i = \\frac{n(n+1)}{2}$$`;
```

---

*测试完成。如果上述公式都能正确显示，说明 LaTeX 渲染功能正常。*
