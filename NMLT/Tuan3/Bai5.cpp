#include <stdio.h>
main()
{
	int a,b,c,d;
	printf("Nhap lan luot 4 so a, b, c, d: ");
	scanf("%d%d%d%d",&a,&b,&c,&d);
	
	if (a<b && a<c && a<d)
		printf("So %d co gia tri nho nhat.",a);
		else if (a>b && c>b && d>b)
			printf("So %d co gia tri nho nhat.",b);
			else if (a>c && b>c && d>c)
				printf("So %d co gia tri nho nhat.",c);
				else if (a>d && b>d && c>d)
					printf("So %d co gia tri nho nhat.",d);
					else printf("Ca 4 so deu bang nhau.");
}







