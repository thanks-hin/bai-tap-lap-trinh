#include <stdio.h>
#include <math.h>
main()
{
	int x,y; float kq,ts,ms;
	printf("Nhap gia tri x va y: ");
	scanf("%d%d",&x,&y);
	ts = sqrt (1 + pow(x,2) + pow(y,2));
	ms = 3 + pow(x + y,2);
	kq = ts/ms;
	printf("Ket qua bieu thuc la: %.4f",kq);
	
}
