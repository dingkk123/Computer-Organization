#include "direct_mapped_cache.h"
#include "string"
#include <fstream>
#include <vector>
#include <map>
using namespace std;

float direct_mapped(string filename, int block_size, int cache_size)
{
    int total_num = -1;
    int hit_num = 0;
    ifstream in;
    in.open(filename);
    vector <string> address;
    vector <string> con;
    while(!in.eof()) //讀取資料 
    {
        string temp;
        in >> temp;
        address.push_back(temp);
    }
    for(int i =0 ; i<address.size() ; i++) 
    {
        string temp = "";
        while(address[i].length()<8)    address[i]="0"+address[i]; //加0在前面補到8位數 
        for(int j = 0; j<address[i].length() ; j++)
        {
            switch(address[i][j]) //把16進位轉成2進位 
            {
                case '0':
                    temp+="0000";
                    break;
                case '1':
                    temp+="0001";
                    break;
                case '2':
                    temp+="0010";
                    break;
                case '3':
                    temp+="0011";
                    break;
                case '4':
                    temp+="0100";
                    break;
                case '5':
                    temp+="0101";
                    break;
                case '6':
                    temp+="0110";
                    break;
                case '7':
                    temp+="0111";
                    break;
                case '8':
                    temp+="1000";
                    break;
                case '9':
                    temp+="1001";
                    break;
                case 'a':
                    temp+="1010";
                    break;
                case 'b':
                    temp+="1011";
                    break;
                case 'c':
                    temp+="1100";
                    break;
                case 'd':
                    temp+="1101";
                    break;
                case 'e':
                    temp+="1110";
                    break;
                case 'f':
                    temp+="1111";
                    break;
            }
        }
        con.push_back(temp);
    }
    map <string,string> table;  //建立以index為key，tag為value的map 
    total_num = con.size();
    int index_num = cache_size/block_size;
    int n = 1;
    int w = 0; //# of index bit
    int a = 0; //# of offset bit
    while(n<index_num) // get the # of index bit
    {
        n*=2;
        w++;
    }
    n = 1;
    while(n<block_size) //get the # of offset bit
    {
        n*=2;
        a++;
    }
    int tag_num = 32-w-a; //get the # of tag bit
    for(int i = 0; i<con.size() ; i++) 
    {
        string tag = con[i].substr(0,tag_num); //get the tag part of the 32-bit address
        string ind = con[i].substr(tag_num,w); //get the index part of the 32-bit address
        if(table.count(ind) == 0) table[ind] = tag; //如果index不在table內，就插入一個新的以index為key，tag為value的資料 
        else//如果index有在map裡 
        {
            if(table[ind] == tag) hit_num++; //如果原本key為index的value為tag，代表hit，hit_num加一 
            else table[ind] = tag; //如果原本key為index的value不為tag，代表hit，hit_num加一，並把key為index的value換成tag 
        }
    }
    /*write your code HERE*/
  
    return (float)hit_num/total_num; //回傳miss rate 
}
