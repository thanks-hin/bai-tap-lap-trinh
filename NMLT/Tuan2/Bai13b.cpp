#include <stdio.h>
int main()
{
	//khai bao bien kieu nguyen
	int mark;
	//in ra man hinh 'Your mark: '
	printf("Your mark: ");
	//nhap gia tri mark
	scanf("%d",&mark);
	//neu gia tri mark > 8 = true  => in ra '500000'
	//neu gia tri mark > 8 = false => in ra '0'
	printf(mark >8? "500000" : "0");
	getchar(); getchar();
	return 0;
}

