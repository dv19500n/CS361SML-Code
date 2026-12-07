3;
val five =3+2;
fun double(x:real) = x*2.0;
double(3.0);
double(2.0);
double(10.0);
fun min(x:real,y) = 
  if(x>y) then y
    else x;
min(3.0,5.0);
min(2.1,5.9);
min(6.6,3.3);
fun factorial(x) = 
  if x=0 then 1
    else x*factorial(x-1);
factorial(7);
factorial(1);
factorial(3);
fun max(x,y,z) =
  if ((x>y) andalso (x>z)) then x
    else (if (y>z) then y else z);
max(1,5,3);
max(8,2,10);
max(3,4,0);
fun gcd(m,n) =
if m=n then n 
  else if m>n then gcd(m-n,n)
    else gcd(m,n-m);
gcd(12,30);
gcd(11,44);
gcd(32,8);
fun fib(x)=
if x=0 orelse x=1 then 1
    else fib(x-1)+fib(x-2);
fib(20);
fib(10);
fib(7);
fun sum(x)=
if x=1 then 1
  else x+sum(x-1);
sum(5);
sum(2);
sum(1);
[1,2,2];
[[2,3],[2],[2,5,6]];
val t1=(1,2,3);
#3(t1);
val it=[1,2,5,6];
tl(it);
hd(it);
fun concat(x,y) =
if x=[] then y
  else hd(x) :: concat(tl(x),y);
concat([2,5],[7,3]);
concat([0,5],[2,7]);
concat([7,8],[5,3]);
fun length(x)=
if x = nil then 0
  else 1+length(tl(x));
length([]);
length([3,2,5,4]);
length([1,1,2,7,2,0,0,5]);
fun doubleall(x)=
if x=[] then []
  else (2*hd(x))::doubleall(tl(x));
doubleall([]);
doubleall([1,1,2,7,2,0,0,5]);
doubleall([3,5,6]);
fun reverse(x)=
if x=nil then []
  else reverse(tl(x))@[hd(x)];
reverse([]);
reverse([2,3,5,8]);
reverse([9,6,2,1,1]);
20 mod 2;
(1,2)=(2,3);
fun filter_even(x)=
if x=[] then []
  else if hd(x) mod 2 = 0 then hd(x)::filter_even(tl(x))
    else filter_even(tl(x));
filter_even([]);
filter_even([2,3,3,4,6,7,8,11,10]);
filter_even([2,2,2,4,4,6]);
fun sum_list(x)=
if x=[] then 0
  else hd(x)+sum_list(tl(x));
sum_list([]);
sum_list([1,2,3,2,21,55]);
sum_list([22,44,3,20]);
(1,2)=(2,3);
fun reverse2(nil)=nil 
  | reverse2(x::xs)= reverse2(xs)@[x];
reverse2([1,2,3,4,5]);
reverse2([3,1,2,56,4,5]);
reverse2([12,56,33,7,2,5]);
fun fact2(0) =1 
  | fact2(n)= n*fact2(n-1);
fact2(0);
fact2(10);
fact2(5);
fun apply2(f,L) =
  if (L=[]) then []
  else f(hd(L))::(apply2(f,tl(L)));
apply2(reverse2,[[2,4,7,1,7],[2,3]]);
apply2(fact2,[0,1,3,5]);
apply2(reverse2,[]);
fun square2(x)= (x:int)*x;
square2(2);
square2(10);
square2(4);
fun exp(x,0)=1
  | exp(x,y) =x*exp(x,y-1);
exp(199,0);
exp(2,6);
exp(5,2);
datatype Nat =Zero|Suc of Nat;
fun plus n Zero=n
  |plus n (Suc(p))=Suc(plus n p);
plus (Suc(Zero)) (Suc(Zero));
plus (Suc(Suc(Suc(Zero)))) (Suc(Suc(Zero)));
plus (Suc(Suc(Zero))) (Suc(Suc(Zero)));
fun times n Zero= Zero
  | times n (Suc(p))=plus (times n p) n;
times (Suc(Suc(Zero))) Zero;
times (Suc(Suc(Zero))) (Suc(Zero));
times (Suc(Suc(Suc(Zero)))) (Suc(Suc(Zero)));
fun natint Zero =0
  | natint (Suc(n))=natint(n)+1;
natint Zero;
natint (Suc(Suc(Zero)));
natint (Suc(Suc(Suc(Suc(Zero)))));
fun intnat 0= Zero
  | intnat n= Suc(intnat(n-1));
intnat 0;
intnat 2;
intnat 4;
fun length2(nil)=0
  | length2(h::t) = 1+length(t);
length2([3,3,6,1]);
length2([]);
length2([3,39,5,27,2]);
fun concat2([],y)=y
  | concat2(h::t, y) = h::concat2(t, y);
concat2([],[3]);
concat2([4,1,5],[1,3]);
concat2([22,6,0,1,23],[95,14,3]);
fun sum([])=0
  | sum(h::t)= h+sum(t);
sum([]);
sum([1,73,5,2,7]);
sum([3,7,1,8]);
fun f(x) = if x=0 then 1 else 5;
map f [1,2,4];
map f[0,0,0,0];
map f[2,1,0,0,3,0];
map f;
datatype 'a BinaryTree =btempty
| bt of 'a *'a BinaryTree *'a BinaryTree;
btempty;
val t = bt(1, btempty, btempty);
val t2= bt(2, bt(3, btempty, btempty), bt(4, btempty, btempty));
val t3 = bt(2, bt(3, bt(5, bt(6, btempty, btempty), bt(7, btempty, btempty)), btempty), bt(4, btempty, btempty));
fun lookup (btempty,_)=false
  | lookup(bt(root:int,left,right),x:int)=
      if (x=root) then true
      else (if(x<=root)then lookup(left,x)
        else lookup(right,x));
lookup(t,1);
lookup(t2,4);
lookup(t3,0);
fun inorder (btempty) = []
  | inorder(bt(root:'a,left,right)) =
  inorder(left) @ (root :: inorder(right));
inorder(t);
inorder(t2);
inorder(t3);
fun preorder (btempty) = []
  | preorder(bt(root:'a,left,right)) =
root :: (preorder(left) @ preorder(right));
preorder(t);
preorder(t2);
preorder(t3);
fun postorder (btempty) = []
  | postorder(bt(root:'a,left,right)) =
(postorder(left) @ postorder(right)) @ (root ::[]);
postorder(t);
postorder(t2);
postorder(t3);
