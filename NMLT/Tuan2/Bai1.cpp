#include <stdio.h>
main()
{
	int n,n1,n2,n3,s;
	printf("Nhap vao so co 3 chu so: ");
	scanf("%d",&n);
	n3 = n % 10, n=n/10;
	n2 = n % 10, n=n/10;
	n1 = n;
	s = n1 + n2 + n3;
	printf ("Tong cac chu so la: %d",s);
}
