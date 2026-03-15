(* Coq 归纳类型 Demo *)

From Stdlib Require Import Arith.

(* 1. 定义一个简单的归纳类型：布尔值 *)
Inductive mybool : Set :=
  | mytrue : mybool
  | myfalse : mybool.

(* 定义布尔否定函数 *)
Definition mynegb (b : mybool) : mybool :=
  match b with
  | mytrue => myfalse
  | myfalse => mytrue
  end.

Compute mynegb mytrue.   (* myfalse *)
Compute mynegb myfalse.  (* mytrue *)

(* 2. 定义一个枚举类型：星期 *)
Inductive day : Set :=
  | monday    : day
  | tuesday   : day
  | wednesday : day
  | thursday  : day
  | friday    : day
  | saturday  : day
  | sunday    : day.

(* 定义下一个工作日的函数 *)
Definition next_workday (d : day) : day :=
  match d with
  | monday    => tuesday
  | tuesday   => wednesday
  | wednesday => thursday
  | thursday  => friday
  | friday    => monday  (* 周五下个工作日是周一 *)
  | saturday  => monday
  | sunday    => monday
  end.

Compute next_workday friday.  (* monday *)

(* 3. 定义一个带参数的类型：自然数（简化版） *)
Inductive my_nat : Set :=
  | my_O : my_nat
  | my_S : my_nat -> my_nat.

(* 加法定义 *)
Fixpoint my_plus (n m : my_nat) : my_nat :=
  match n with
  | my_O => m
  | my_S n' => my_S (my_plus n' m)
  end.

(* 将 my_nat 转换为 Coq 的 nat *)
Fixpoint my_nat_to_nat (n : my_nat) : nat :=
  match n with
  | my_O => O
  | my_S n' => S (my_nat_to_nat n')
  end.

Compute my_nat_to_nat (my_plus (my_S (my_S my_O)) (my_S my_O)).
(* 结果: 3 *)

(* 4. 定义一个二叉树类型 *)
Inductive btree (A : Type) : Type :=
  | leaf : A -> btree A
  | node : btree A -> btree A -> btree A.

(* 树的高度 *)
Fixpoint height {A : Type} (t : btree A) : nat :=
  match t with
  | leaf _ _ => 1
  | node _ l r => max (height l) (height r) + 1
  end.

(* 测试 *)
Definition sample_tree : btree nat :=
  node nat (leaf nat 1) (node nat (leaf nat 2) (leaf nat 3)).

Compute height sample_tree.  (* 3 *)

(* 5. 定义一个列表类型（简化版） *)
Inductive my_list (A : Type) : Type :=
  | nil : my_list A
  | cons : A -> my_list A -> my_list A.

(* 列表长度 *)
Fixpoint my_length {A : Type} (l : my_list A) : nat :=
  match l with
  | nil _ => 0
  | cons _ _ l' => S (my_length l')
  end.

(* 列表连接 *)
Fixpoint my_append {A : Type} (l1 l2 : my_list A) : my_list A :=
  match l1 with
  | nil _ => l2
  | cons _ x l1' => cons A x (my_append l1' l2)
  end.

Definition my_list1 := cons nat 1 (cons nat 2 (cons nat 3 (nil nat))).
Definition my_list2 := cons nat 4 (cons nat 5 (nil nat)).

Compute my_length my_list1.  (* 3 *)
Compute my_length (my_append my_list1 my_list2).  (* 5 *)

(* 6. 定义一个命题：偶数 *)
Inductive is_even : nat -> Prop :=
  | even_0 : is_even 0
  | even_SS : forall n : nat, is_even n -> is_even (S (S n)).

(* 证明 4 是偶数 *)
Lemma four_is_even : is_even 4.
Proof.
  apply even_SS.
  apply even_SS.
  apply even_0.
Qed.

(* 7. 带索引的类型展示了 Coq 的强大类型系统 *)
(* 详细内容可参考 stdlib 的 Vector 库 *)
(* 这里展示一个简化版本，理解索引类型即可 *)
