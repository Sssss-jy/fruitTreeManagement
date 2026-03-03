<%--
  Created by IntelliJ IDEA.
  User: lenovo
  Date: 2026/2/1
  Time: 20:05
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>智慧果园</title>
    <script src="${pageContext.request.contextPath}/static/js/jquery.min.js"></script>
    <script src="${pageContext.request.contextPath}/static/js/echarts.min.js"></script>
    <style>
        body {
            margin: 0;
            padding: 20px;
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
        }

        .chart-container {
            width: 100%;
            height: 600px;
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.1);
            padding: 20px;
            box-sizing: border-box;
            margin: 0 auto;
        }

        .page-title {
            text-align: center;
            color: #2e7d32;
            margin-bottom: 20px;
            font-size: 24px;
            font-weight: bold;
        }

        .container {
            max-width: 95%;
            margin: 0 auto;
        }
    </style>
    <script>
        $(function(){
            $.get("${pageContext.request.contextPath}/orchard?methodName=groupResult",function(data){
                let result = JSON.parse(data);
                let typeNames=[];
                let areas=[];
                let counts=[];
                $(result).each(function(index,ele){
                    typeNames[index] = ele.typeName;
                    areas[index] = ele.sum;
                    counts[index] = ele.count;
                })

                console.log('数据类型数量:', typeNames.length);
                console.log('类型名称:', typeNames);

                // 基于准备好的dom，初始化echarts实例
                var myChart = echarts.init(document.getElementById('chart-container'));

                // 根据数据数量动态调整配置
                var dataLength = typeNames.length;
                var barWidth = Math.max(20, Math.min(60, 800 / dataLength)); // 动态计算柱状图宽度

                // 如果数据类型太多，添加数据缩放组件
                var dataZoomOption = dataLength > 15 ? [{
                    type: 'slider',
                    show: true,
                    xAxisIndex: [0],
                    start: 0,
                    end: Math.min(100, (15 / dataLength) * 100),
                    bottom: 30,
                    height: 20,
                    handleSize: 20,
                    fillerColor: 'rgba(46, 125, 50, 0.2)'
                }] : [];

                // 指定图表的配置项和数据
                var option = {
                    title: {
                        text: '果树类型统计',
                        left: 'center',
                        textStyle: {
                            fontSize: 18,
                            fontWeight: 'bold',
                            color: '#333'
                        }
                    },
                    tooltip: {
                        trigger: 'axis',
                        axisPointer: {
                            type: 'shadow'
                        },
                        formatter: function(params) {
                            var html = '<div style="font-weight: bold; margin-bottom: 5px;">' + params[0].name + '</div>';
                            for (var i = 0; i < params.length; i++) {
                                html += '<span style="display:inline-block;margin-right:5px;border-radius:50%;width:10px;height:10px;background-color:'
                                    + params[i].color + '"></span>';
                                html += params[i].seriesName + ': <span style="font-weight:bold">' + params[i].value;
                                if (i === 0) {
                                    html += ' 亩</span><br/>';
                                } else {
                                    html += ' 个</span><br/>';
                                }
                            }
                            return html;
                        }
                    },
                    legend: {
                        data: ['占地面积（亩）','果园数量（个）'],
                        top: 35,
                        left: 'center'
                    },
                    grid: {
                        left: '3%',
                        right: '4%',
                        bottom: dataLength > 15 ? '18%' : '10%',
                        top: '20%',
                        containLabel: true
                    },
                    xAxis: {
                        type: 'category',
                        data: typeNames,
                        axisLabel: {
                            interval: 0, // 强制显示所有标签
                            rotate: dataLength > 8 ? 30 : 0, // 如果类型多就旋转标签
                            textStyle: {
                                fontSize: 12,
                                color: '#666'
                            },
                            formatter: function(value) {
                                // 如果标签太长就截断
                                return value.length > 10 ? value.substring(0, 8) + '...' : value;
                            }
                        },
                        axisLine: {
                            lineStyle: {
                                color: '#ccc'
                            }
                        },
                        axisTick: {
                            alignWithLabel: true
                        }
                    },
                    yAxis: [
                        {
                            type: 'value',
                            name: '占地面积（亩）',
                            position: 'left',
                            axisLine: {
                                show: true,
                                lineStyle: {
                                    color: '#2e7d32'
                                }
                            },
                            axisLabel: {
                                formatter: '{value}'
                            },
                            splitLine: {
                                lineStyle: {
                                    type: 'dashed',
                                    color: '#e0e0e0'
                                }
                            }
                        },
                        {
                            type: 'value',
                            name: '果园数量（个）',
                            position: 'right',
                            axisLine: {
                                show: true,
                                lineStyle: {
                                    color: '#ff9800'
                                }
                            },
                            axisLabel: {
                                formatter: '{value}'
                            },
                            splitLine: {
                                show: false
                            }
                        }
                    ],
                    series: [
                        {
                            name: '占地面积（亩）',
                            type: 'bar',
                            data: areas,
                            barWidth: barWidth + 'px',
                            itemStyle: {
                                color: '#2e7d32'
                            },
                            label: {
                                show: true,
                                position: 'top',
                                formatter: '{c}亩',
                                fontSize: 11
                            }
                        },
                        {
                            name: '果园数量（个）',
                            type: 'bar',
                            data: counts,
                            barWidth: barWidth + 'px',
                            yAxisIndex: 1,
                            itemStyle: {
                                color: '#ff9800'
                            },
                            label: {
                                show: true,
                                position: 'top',
                                formatter: '{c}个',
                                fontSize: 11
                            }
                        }
                    ]
                };

                // 如果数据太多，添加数据缩放配置
                if (dataLength > 15) {
                    option.dataZoom = dataZoomOption;
                }

                // 使用刚指定的配置项和数据显示图表
                myChart.setOption(option);

                // 窗口大小改变时重新渲染图表
                window.onresize = function() {
                    myChart.resize();
                };
            }).fail(function() {
                console.error('数据加载失败');
                document.getElementById('chart-container').innerHTML =
                    '<div style="text-align:center;padding:50px;color:#999;">数据加载失败，请刷新页面重试</div>';
            });
        });
    </script>
</head>
<body>
<div class="container">
    <h1 class="page-title">智慧果园管理系统</h1>
    <div id="chart-container" class="chart-container"></div>
</div>
</body>
</html>







<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<html>--%>
<%--<head>--%>
<%--    <title>智慧果园</title>--%>
<%--    <script src="${pageContext.request.contextPath}/static/js/jquery.min.js"></script>--%>
<%--    <script src="${pageContext.request.contextPath}/static/js/echarts.min.js"></script>--%>

<%--    <script>--%>
<%--        $(function(){--%>
<%--            $.get("${pageContext.request.contextPath}/orchard?methodName=groupResult",function(data){--%>
<%--                let result = JSON.parse(data);--%>
<%--                let typeNames=[];--%>
<%--                let areas=[];--%>
<%--                let counts=[];--%>
<%--                $(result).each(function(index,ele){--%>
<%--                    typeNames[index] = ele.typeName;--%>
<%--                    areas[index] = ele.sum;--%>
<%--                    counts[index] = ele.count;--%>
<%--                })--%>

<%--                // 基于准备好的dom，初始化echarts实例--%>
<%--                var myChart = echarts.init(document.getElementById('main'));--%>

<%--                // 指定图表的配置项和数据--%>
<%--                var option = {--%>
<%--                    title: {--%>
<%--                        text: '果树类型统计',--%>
<%--                    },--%>
<%--                    tooltip: {--%>
<%--                    },--%>
<%--                    legend: {--%>
<%--                        data: ['占地面积','果园数量'],--%>
<%--                    },--%>
<%--                    xAxis: {--%>
<%--                        data: typeNames,--%>
<%--                        categoryGap:'10%',--%>
<%--                    },--%>
<%--                    yAxis: {--%>
<%--                    },--%>
<%--                    series: [--%>
<%--                        {--%>
<%--                            name: '占地面积',--%>
<%--                            type: 'bar',--%>
<%--                            data: areas,--%>
<%--                            barWidth: '20%'--%>
<%--                        },--%>
<%--                        {--%>
<%--                            name: '果园数量',--%>
<%--                            type: 'bar',--%>
<%--                            data: counts,--%>
<%--                            barWidth: '20%'--%>
<%--                        }--%>
<%--                    ],--%>

<%--                };--%>

<%--                // 使用刚指定的配置项和数据显示图表。--%>
<%--                myChart.setOption(option);--%>
<%--            })--%>
<%--        });--%>
<%--    </script>--%>
<%--</head>--%>
<%--<body>--%>
<%--    <div id="main" style="width:1800px;height:400px;left:-200px"></div>--%>

<%--</body>--%>
<%--</html>--%>
