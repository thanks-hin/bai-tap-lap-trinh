#include <stdio.h>
int main()
{
	char diem;
	printf("Nhap diem (E,V,G,A,F): ");
	scanf("%c",&diem);
	switch (diem)
	{
		case 'E': printf("Excellent"); break;
		case 'V': printf("Very Good"); break;
		case 'G': printf("Good"); break;
		case 'A': printf("Average"); break;
		case 'F': printf("Fail"); break;
		default: printf("Diem khong hop le");
	}
}

