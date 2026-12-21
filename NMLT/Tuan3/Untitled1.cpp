#include<stdio.h>

int main()

{

char ch;

printf("Enter the character: ");

scanf("%c",&ch); //Input a character

printf("\nThe ASCII value of your entered character is : %d",ch); //Print ASCII value of the character

if(ch>=97&&ch<=122) //Condition for small case letter

{

printf("\nYour entered character is a small case letter");

}

if(ch>=65&&ch<=90) //Condition for capital letter

{

printf("\nYour entered character is a capital letter");

}

if(ch>=48&&ch<=57) //Condition for digit

{

printf("\nYour entered character is a digit");

}

if((ch>=0&&ch<48)||(ch>57&&ch<65)||(ch>90&&ch<97)||ch>122) //Condition for special symbol

{

printf("\nYour entered character is a special symbol");

}
}

