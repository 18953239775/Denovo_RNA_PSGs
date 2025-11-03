
df <- read.csv("A_刺激相关的基因.csv",header = T)
head(df)
library(ggplot2)
# levels()不能有重复值，适应unique去重
# rev函数使不同水平的顺序进行颠倒
color <- setNames("#E93BD5",
                  "all")
df$Descrption <- factor(df$term,
                        levels = rev(unique(df$term)),
                        ordered = T)
# 建立数据与图形的映射关系，即确定点的（x,y）坐标，绘制散点图
p1 <- ggplot(df, aes(x= Cluster_frequency,
                     y= term,
                     fill = Group
                     ))+
  geom_bar(stat = "identity",
           width = 0.7,
           position = position_dodge(0.8)
           )+
  scale_fill_manual(values = color)#改变颜色。用微信加ai改变的
p1

p3 <- p1 + geom_text(aes(group = Group, 
                         label = Cluster_frequency),
                     position = position_dodge2(width =0.8),
                     size=2,
                     hjust="left")+
  labs(x="Number of PSGs",y="",fill="")
p3
ggsave(file="A_刺激相关PSGs.pdf",plot=p3,width = 5,height = 4)#输入想保存的文件名字，然后输入赋值，高4宽5
