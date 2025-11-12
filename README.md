#### 测试环境：imx8mp

#### 内核版本：5.15.71

##### 设备树

```
&flexspi {
        pinctrl-names = "default";
        pinctrl-0 = <&pinctrl_flexspi0>;
        status = "disable";
};

&iomuxc {
		...
		pinctrl-0 = <&pinctrl_flexspi0>;
		...
};
```

