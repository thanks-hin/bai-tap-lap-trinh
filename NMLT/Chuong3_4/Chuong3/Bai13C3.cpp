#include <stdio.h>
int main()
{
	float diem_so; char diem_chu;
	printf("Nhap diem thi theo thang diem 10: ");
	scanf("%f",&diem_so);
	if (diem_so >= 0 && diem_so <= 10)
		{if (diem_so >= 8.5 && diem_so <= 10)
			diem_chu = 'A';
			else if (diem_so >= 7 && diem_so <= 8.4)
			diem_chu = 'B';
			else if (diem_so >= 5.5 && diem_so <= 6.9)
				diem_chu = 'C';
				else if (diem_so >= 4 && diem_so <= 5.4)
					diem_chu = 'D';
					else if (diem_so < 4 && diem_so > 0)
						diem_chu = 'F';}
	(diem_so >= 0 && diem_so <= 10) ?
	printf("Diem chu: %c.",diem_chu) : printf("Diem so khong hop le.");
}

