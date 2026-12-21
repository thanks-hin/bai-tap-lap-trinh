#include <stdio.h>
main()
{
	int a,b,c,d,t_gian;
	printf("Nhap lan luot 4 so a, b, c, d: ");
	scanf("%d%d%d%d",&a,&b,&c,&d);
	//doi a thanh so nho nhat
	if (a > b)
	{
		t_gian = a; a = b; b = t_gian;
	}
	if (a > c)
	{
		t_gian = a; a = c; c = t_gian;
	}
	if (a > d)
	{
		t_gian = a; a = d; d = t_gian;
	}
	//doi b thanh so nho t2
	if (b > c)
	{
		t_gian = b; b = c; c = t_gian;
	}
	if (b > d)
	{
		t_gian = b; b = d; d = t_gian;
	}
	//doi c thanh so nho t3
	if (c > d)
	{
		t_gian = c; c = d; d = t_gian;
	}
	printf("So duoc sap xep theo thu tu tang dan: %d %d %d %d.",a,b,c,d);
}
