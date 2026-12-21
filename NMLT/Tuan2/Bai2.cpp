#include <stdio.h>
main()
{
	float kq,x2; int x1;
	printf("Nhap vao so nguyen x: ");
	scanf("%d",&x1);
	x2 = x1*x1;
	kq = x2 / (1+x2/(1+x2/(1+x2)));
	printf("Ket qua bieu thuc: %.4f",kq);
}
