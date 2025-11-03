yzz <- read.csv("A_林线psg表达量.csv", header = T)
head(yzz)
library(tidyverse)

df2 <- subset(yzz,B_BYDJA.FPKM!=0 & B_MZDJA.FPKM!=0 & B_NPDJA.FPKM!=0,
              c("Gene_ID","B_BYDJA.FPKM","B_MZDJA.FPKM","B_NPDJA.FPKM")) 
head(df2,2)
sapply(df2[, c("B_BYDJA.FPKM", "B_MZDJA.FPKM", "B_NPDJA.FPKM")], class)
# 转换为数值型（注意：如果原数据中有非数字字符，会产生NA）
df2[, c("B_BYDJA.FPKM", "B_MZDJA.FPKM", "B_NPDJA.FPKM")] <- 
  lapply(df2[, c("B_BYDJA.FPKM", "B_MZDJA.FPKM", "B_NPDJA.FPKM")], as.numeric)
df2$ave <- rowMeans(df2[, c("B_BYDJA.FPKM", "B_MZDJA.FPKM", "B_NPDJA.FPKM")])
head(df2,2)
write.csv(df2,file="G_标准作图数据.csv",quote = F, row.names = T)
head(df2)

df3 <- read.csv("G_标准作图数据.csv",header = T)
library(viridis)
library(RColorBrewer)
library(ggtern)
# remove.packages("ggtern")
# install.packages("ggtern")
# # install.packages("ggplot2")
# remove.packages("ggplot2")
library(ggplot2)
head(df3)
data <- df3[,3:6]
head(data)
df4 <- log2(data+1)
head(df4)
#write.table(df1,"苔原表达基因log化.csv",sep=",",append=T,col.names = T,row.names = FALSE)

mydata <- data.frame(df3$Gene_ID,df4)
head(mydata)
# 建立数据映射关系，绘制三元图
p1 <- ggtern(data = mydata, aes(x=B_NPDJA.FPKM, y=B_MZDJA.FPKM, z=B_BYDJA.FPKM))+
  geom_point(aes(size=ave,color=ave),alpha=0.8)
p1
#p2 <- p1+scale_color_gradient2(low = "#00A08A", mid = "white", high="#FF0000",midpoint = mean(mydata$yzz.ave_log2.FPKM.1.))
# p2
p2 <- p1+scale_color_gradientn(colors=c( "#FF0000FF", "#FFBF00FF", "#80FF00FF", "#00FF40FF" ,"#00FFFFFF", "#0040FFFF","#8000FFFF","#FF00BFFF"))+
  theme_bw()+
  theme_showarrows()+
  theme(panel.background = element_rect(fill='white', colour='black'))+
  theme(axis.title = element_text(color='black',size=18,face = "bold"))+
  theme(axis.ticks.length = unit(0.4,"lines"), axis.ticks = element_line(color='black'))+
  theme(axis.line = element_line(colour = "black"))+
  theme(axis.text=element_text(colour='black',size=18))+
  #scale_color_manual(values = Palette)+
  theme(legend.text=element_text(size=16,face = "bold"))+
  # theme(legend.position = c(0,0.95),legend.justification = c(0,1))+
  # theme_legend_position(x = "tr")+
  theme(legend.box.just = "left",legend.title = element_text(color = "black",size = 16,face = "bold"))+
  guides(color = guide_legend(override.aes = list(size = 6),keyheight = 1.4))
p2
ggsave(file="三元图.pdf",plot=p2,width = 10,height = 10)#输入想保存的文件名字，然后输入赋值，高4宽5
# windowsFonts(A=windowsFont("Times New Roman"),
#B=windowsFont("Arial"))
# p7 <- p2+theme(text=element_text(family="A",face="bold",size=15),axis.text=element_text(color="black"))
# p7
# install.packages("eoffice")
library(eoffice)
topptx(filename="三元相图.pptx",height = 6,width = 6)
# 保存pdf
ggsave(file="三元图.pdf",plot=p2,width = 10,height = 4)#输入想保存的文件名字，然后输入赋值，高4宽5


#尝试不同的主题
p3<-p2+theme_minimal()+
  theme_legend_position(x = "topleft")
p3
p4<-p2+theme_bw()+
  theme_legend_position(x = "tr")
p4
p5<-p2+theme_void()+
  theme_legend_position(x = "tr")
p5
p6 <- p2+theme_tropical()+
  theme_legend_position(x = "tr")+
  theme(legend.text=element_text(size=16,face = "bold"))+
  theme(legend.position = c(0,0.95),legend.justification = c(0,1))+
  theme(legend.box.just = "left",legend.title = element_text(color = "black",size = 16,face = "bold"))+
  guides(color = guide_legend(override.aes = list(size = 6),keyheight = 1.4))
p6
windowsFonts(A=windowsFont("Times New Roman"),
             B=windowsFont("Arial"))
p6+theme(text=element_text(family="A",face="bold",size=15))
