#include <stdio.h>
#include <math.h>
main()
{
	float p,s,a,b,c;
	printf("Nhap do dai 3 canh cua tam giac: ");
	scanf("%f%f%f",&a,&b,&c);
	p = (a+b+c) / 2;
	s = sqrt(p*(p-a)*(p-b)*(p-c));
	printf("Chu vi cua tam giac la: %.2f",p*2);
	printf("\nDien tich cua tam giac la: %.2f",s);

}
