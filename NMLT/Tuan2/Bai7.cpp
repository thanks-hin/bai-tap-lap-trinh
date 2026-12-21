#include <stdio.h>
main()
{
	int a,b,c;
	printf("Nhap so a: ");
	scanf("%d",&a);
	printf("Nhap so b: ");
	scanf("%d",&b);
	c=a; a=b; b=c;
	printf("Gia tri cua a: %d",a);
	printf("\nGia tri cua b: %d",b);
}
