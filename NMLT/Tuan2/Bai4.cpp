#include <stdio.h>
#include <math.h>
main ()
{
	int x1,y1,x2,y2; float kc;
	//nhap dl
	printf("Input x1: ");
	scanf("%d",&x1);
	printf("Input y1: ");
	scanf("%d",&y1);
	printf("Input x2: ");
	scanf("%d",&x2);
	printf("Input y2: ");
	scanf("%d",&y2);
	//tinh
	kc = sqrt(pow(x1-x2,2) + pow(y1-y2,2));
	printf("Distance between the said points: %.4f",kc);
	
}
