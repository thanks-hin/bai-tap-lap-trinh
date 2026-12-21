#include <stdio.h>
int main()
{
	int a,b,c;
	printf("Nhap vao lan luot do dai 3 canh tam giac: ");
	scanf("%d%d%d",&a,&b,&c);
	if (a+b>c && a+c>b && b+c>a)
	{
		if (a!=b && a!=c && b!=c)
			printf("Day la tam giac thuong.");
		else if (a==b || a==c || b==c)
			printf("Day la tam giac can.");
		else if (a==c && b==c && a==b)
			printf("Day la tam giac deu.");
	}
	else printf("Khong lap duoc thanh tam giac.");
}

