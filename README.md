# Coq 归纳类型 Demo

## 简介

展示 Coq 中归纳类型的定义和使用，包括简单枚举类型、递归类型、带参数的类型等。

## 基本原理

归纳类型是 Coq 的核心概念：

- **归纳定义**：使用 `Inductive` 关键字定义新类型
- **构造函数**：每个分支是一个构造函数
- **递归类型**：类型定义中引用自身
- **依赖类型**：类型可以依赖于值

## 启动和使用

### 运行
```bash
coqc demo.v
```

## 教程

### 1. 简单枚举类型

```coq
Inductive mybool : Set :=
  | mytrue : mybool
  | myfalse : mybool.
```

- `Inductive` 关键字定义归纳类型
- `Set` 表示类型级别
- 每个构造函数产生该类型的一个值

### 2. 带参数的类型

```coq
Inductive btree (A : Type) : Type :=
  | leaf : A -> btree A
  | node : btree A -> btree A -> btree A.
```

- 参数 `A : Type` 使类型可泛型
- `btree A` 是返回 `Type` 的函数

### 3. 递归类型

```coq
Inductive my_nat : Set :=
  | my_O : my_nat
  | my_S : my_nat -> my_nat.
```

- `my_S` 构造函数引用 `my_nat` 自身
- 这是定义自然数的基础

### 4. 命题作为类型

```coq
Inductive is_even : nat -> Prop :=
  | even_0 : is_even 0
  | even_SS : forall n : nat, is_even n -> is_even (S (S n)).
```

- 返回 `Prop` 表示这是命题
- 可以用来证明数的性质

### 5. 依赖类型

```coq
Inductive vec (A : Type) : nat -> Type :=
  | vnil : vec A 0
  | vcons : forall n : nat, A -> vec A n -> vec A (S n).
```

- 长度 `n` 成为类型的一部分
- 可以在类型层面保证长度正确

## 关键代码详解

### 二叉树定义

```coq
Inductive btree (A : Type) : Type :=
  | leaf : A -> btree A
  | node : btree A -> btree A -> btree A.
```

- `leaf` 构造叶子节点
- `node` 构造内部节点，包含左右子树
- `A` 参数使树可以存储任意类型

### 偶数命题

```coq
Inductive is_even : nat -> Prop :=
  | even_0 : is_even 0
  | even_SS : forall n : nat, is_even n -> is_even (S (S n)).
```

- 归纳定义偶数：0 是偶数，如果 n 是偶数则 S(S n) 也是偶数
- 这是一个递归命题定义

### 向量（依赖类型）

```coq
Inductive vec (A : Type) : nat -> Type :=
  | vnil : vec A 0
  | vcons : forall n : nat, A -> vec A n -> vec A (S n).
```

- 长度编译进类型
- `vnil` 长度为 0
- `vcons` 从长度 n 构造长度 S n
