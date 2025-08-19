import 'package:finance/colors.dart';
import 'package:finance/pages/Models/finance_model.dart';
import 'package:finance/pages/home/Cubit/addCubit/add_data_cubit.dart'
    show AddDataCubit, AddDataState;
import 'package:finance/pages/home/Cubit/fetch_data_cubit.dart';
import 'package:finance/pages/home/Plus_Page/Widgets/Kaypad.dart';
import 'package:finance/pages/home/Widgets/plus_minus_done_cancel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// ignore: must_be_immutable
class AddPage extends StatefulWidget {
  final bool isplus;
  FinanceModel? financeModel;
  AddPage({super.key, required this.isplus, this.financeModel});

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  TextEditingController Detailscontroller = TextEditingController();
  String num = "";
  String total_sum = "  ";
  @override
  @override
  void initState() {
    super.initState();
    if (widget.financeModel != null) {
      setState(() {
        Detailscontroller.text = widget.financeModel!.details ?? "";
        num = widget.financeModel!.financeValue! < 0
            ? (widget.financeModel!.financeValue! * -1).toString()
            : (widget.financeModel!.financeValue!).toString();
      });
    }
  }

  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            widget.isplus ? "Plus" : "Minus",
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: BlocProvider(
          create: (context) => AddDataCubit(),
          child: BlocBuilder<AddDataCubit, AddDataState>(
            builder: (context, state) {
              return Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              color: kPrimaryPurple,
                              borderRadius: BorderRadius.circular(13),
                            ),
                            child: TextField(
                              controller: Detailscontroller,
                              style: TextStyle(
                                color: kSeconderyPurple,
                                fontSize: 22,
                              ),
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: " Details here ..... ",
                                contentPadding: EdgeInsets.all(16),
                                prefix: SizedBox(width: 30),
                                hintStyle: TextStyle(color: kSeconderyPurple),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 60,
                            decoration: BoxDecoration(
                              color: widget.isplus
                                  ? kSeconderyGreen
                                  : kSeconderyRed,
                              borderRadius: BorderRadius.circular(13),
                            ),
                            child: Center(
                              child: Text(
                                widget.isplus
                                    ? (num == "" ? "+ 0.0" : "+ " + "$num")
                                    : (num == "" ? "- 0.0" : "- " + "$num"),
                                style: TextStyle(
                                  color: widget.isplus
                                      ? kPrimaryGreen
                                      : kPrimaryRed,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Expanded(
                      flex: 5,
                      child: Column(
                        children: [
                          Row(
                            children: [
                              kayPadItems(
                                onTap: () {
                                  setState(() {
                                    num = num + "7";
                                  });
                                },
                                title: "7",
                              ),
                              kayPadItems(
                                onTap: () {
                                  setState(() {
                                    num = num + "8";
                                  });
                                },
                                title: "8",
                              ),
                              kayPadItems(
                                onTap: () {
                                  setState(() {
                                    num = num + "9";
                                  });
                                },
                                title: "9",
                              ),
                            ],
                          ),

                          Row(
                            children: [
                              kayPadItems(
                                onTap: () {
                                  setState(() {
                                    num = num + "4";
                                  });
                                },
                                title: "4",
                              ),
                              kayPadItems(
                                onTap: () {
                                  setState(() {
                                    num = num + "5";
                                  });
                                },
                                title: "5",
                              ),
                              kayPadItems(
                                onTap: () {
                                  setState(() {
                                    num = num + "6";
                                  });
                                },
                                title: "6",
                              ),
                            ],
                          ),

                          Row(
                            children: [
                              kayPadItems(
                                onTap: () {
                                  setState(() {
                                    num = num + "1";
                                  });
                                },
                                title: "1",
                              ),
                              kayPadItems(
                                onTap: () {
                                  setState(() {
                                    num = num + "2";
                                  });
                                },
                                title: "2",
                              ),
                              kayPadItems(
                                onTap: () {
                                  setState(() {
                                    num = num + "3";
                                  });
                                },
                                title: "3",
                              ),
                            ],
                          ),

                          Row(
                            children: [
                              kayPadItems(
                                onTap: () {
                                  setState(() {
                                    num.contains(".") ? null : num = num + ".";
                                  });
                                },
                                title: ".",
                              ),
                              kayPadItems(
                                onTap: () {
                                  setState(() {
                                    num = num + "0";
                                  });
                                },
                                title: "0",
                              ),
                              kayPadItems(
                                onTap: () {
                                  setState(() {
                                    num == ""
                                        ? null
                                        : num = num.substring(
                                            0,
                                            num.length - 1,
                                          );
                                  });
                                },
                                title: "<",
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Spacer(),
                    Plus_minus(
                      title1: widget.financeModel == null ? 'Add' : 'Save',
                      title2: 'Cancel',
                      addIcon: Icons.done,
                      removeIcon: Icons.cancel,
                      color: kSeconderyBlue,
                      onTap1: () {
                        if (Detailscontroller.text.isEmpty && num.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Please fill all fields")),
                          );
                          return;
                        } else if (Detailscontroller.text.isEmpty) {
                          Detailscontroller.text = "No Title";
                        }
                        try {
                          if (widget.financeModel != null) {
                            widget.financeModel!.details =
                                Detailscontroller.text;
                            widget.financeModel!.financeValue = widget.isplus
                                ? double.parse(num)
                                : double.parse(num) < 0
                                ? double.parse(num)
                                : double.parse(num) * -1;
                            widget.financeModel!.save();

                          } else {
                            BlocProvider.of<AddDataCubit>(context).addData(
                              FinanceModel(
                                details: Detailscontroller.text,
                                financeValue: widget.isplus
                                    ? double.parse(num)
                                    : double.parse(num) * -1,
                                date: DateTime.now(),
                              ),
                            );
                          }
                        

                          BlocProvider.of<FetchDataCubit>(
                            context,
                          ).fetchData(); // تحديث Today Balance
                          BlocProvider.of<FetchDataCubit>(
                            context,
                          ).FatchDateData(
                            datetime: BlocProvider.of<FetchDataCubit>(
                              context,
                            ).sel,
                          ); // تحديث اللستة حسب sel

                         
                          Navigator.pop(context);

                         
                          // Detailscontroller.clear();
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Please fill all fields")),
                          );
                        }
                      },
                      onTap2: () {
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
