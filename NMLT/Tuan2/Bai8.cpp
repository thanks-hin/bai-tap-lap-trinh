#include <stdio.h>

main()
{
	int a,b,b1,b2,b3,kq;
	printf("Nhap so nhan a: ");
	scanf("%d",&a);
	printf("Nhap so nhan b: ");
	scanf("%d",&b);
	kq = a*b;
	b1 = b % 10;
	b2 = (b % 100)/10;
	b3 = b/100;
	printf("%7d\n",a);
	printf("%3s%4d\n","x",b);
	printf("%7s\n","------");
	printf("%7d\n",a*b1);
	printf("%6d\n",a*b2);
	printf("%5d\n",a*b3);
	printf("%7s\n","------");
	printf("%7d",a*b);
	
}
