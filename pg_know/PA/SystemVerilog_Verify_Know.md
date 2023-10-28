# System verilog语法特点
## 断言内不能使用类成员变量
```systemverilog
property ck_a;
    @(posedge clk) conf
    |-> a == u_class.a; //错误的参考
endproperty
```
* 仿真环境：modelsim
* 可能原因：类无法在property中执行方法
* 解决办法：增加中间变量

## 类成员不要使用不定数组
```systemverilog
class a;
integer dat [];//无法从外部访问

endclass

```
* 仿真环境：modelsim
* 可能原因：不定位宽的数组是动态数组，无法传递到别的区域
* 解决办法：使用静态定宽数组

