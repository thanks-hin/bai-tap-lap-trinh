#include <stdio.h>
#include <math.h>
main()
{
	float dt,ch,cv1,cv2;
	printf("Nhap do dai 2 canh vuong cua tam giac vuong: ");
	scanf("%f %f", &cv1,&cv2);
	ch = sqrt(pow(cv1,2) + pow(cv2,2));
	dt = (cv1*cv2) / 2;
	printf("Canh huyen tam giac vuong la: %.4f",ch);
	printf("\nDien tich tam giac vuong la: %.4f", dt);
}
