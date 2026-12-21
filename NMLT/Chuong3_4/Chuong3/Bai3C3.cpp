#include <stdio.h>
int main()
{
	int a,b,c;
	printf("1st Number = ");
	scanf("%d",&a);
	printf("2nd Number = ");
	scanf("%d",&b);
	printf("3rd Number = ");
	scanf("%d",&c);
	if (a > b && a > c)
		printf("The 1st Number is the greatest among three.");
		else if (b > a && b > c)
			printf("The 2nd Number is the greatest among three.");
			else if (c > a && c > b)
				printf("The 3rd Number is the greatest among three.");
				else printf("There is no greatest number among three.");
				
}

