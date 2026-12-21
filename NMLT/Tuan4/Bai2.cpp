#include <stdio.h>
main()
{
	int n,i,kq;
	printf("Nhap so giai thua n: ");
	scanf("%d",&n);
	for (i=1;i<=n;i++)
		kq = kq * i;
	printf("%d! = %d",n,kq);
}
