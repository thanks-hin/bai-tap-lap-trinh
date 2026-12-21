#include <stdio.h>
main()
{
	int a,b,c;
	printf("Nhap vao do dai 3 canh tam giac: ");
	scanf("%d%d%d",&a,&b,&c);
	printf("Hinh nay la hinh tam giac: ");
	if (a+b>c && a+c>b && b+c>a)
	{
		if (a==b && a==c)
			printf("deu.");
			else if (a==b || a==c || b==c)
				printf("can.");
				else if (a*a == b*b + c*c || b*b == a*a + c*c || c*c == a*a + b*b)
					printf("vuong.");
					else if (a*a > b*b + c*c || b*b > a*a + c*c || c*c > a*a + b*b)
						printf("tu.");
						else printf("nhon.");
	}
	else printf("Khong phai hinh tam giac.");
}
