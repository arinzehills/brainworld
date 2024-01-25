import 'package:brainworld/components/drawer.dart';
import 'package:brainworld/components/myappbar.dart';
import 'package:brainworld/components/no_items_widget.dart';
import 'package:brainworld/components/profile_user_widget.dart';
import 'package:brainworld/components/utilities_widgets/my_navigate.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/controllers/poll_controller.dart';
import 'package:brainworld/models/polls_model.dart';
import 'package:brainworld/models/user.dart';
import 'package:brainworld/pages/chats/chat.dart';
import 'package:brainworld/pages/polls/add_poll.dart';
import 'package:brainworld/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:socket_io_client/socket_io_client.dart';

class Polls extends StatefulWidget {
  const Polls({Key? key}) : super(key: key);

  @override
  State<Polls> createState() => _PollsState();
}

class _PollsState extends State<Polls> {
  late Socket socket;
  var user;
  bool loading = false;
  List<PollsModel> polls = [];
  PollsController pollsListController = PollsController();

  void setStateIfMounted(f) {
    if (mounted) setState(f);
  }

  @override
  void initState() {
    super.initState();
    getUserFromStorage();
    socketServer();
    setState(() => {loading = true});
    getPollss();
    setState(() => {loading = false});
  }

  getUserFromStorage() async {
    var userValue = await AuthService().getuserFromStorage();
    setState(() {
      user = userValue;
    });
  }

  void socketServer() {
    try {
      socket = io(
          socketUrl,
          OptionBuilder().setTransports(['websocket']) // for Flutter or Dart VM
              .build());
      socket.connect();
      socket.on('connect', (data) => print('Connected:' + socket.id!));
      socket.on('connect_error',
          (error) => print('Connnection Error:' + error.message.toString()));
      socket.on('error', (error) => print('Error:' + error.message.toString()));
    } catch (e) {
      print(e.toString());
    }
  }

  void getPollss() {
    socket.emit('pollReaction', {
      'pollReaction': {'reactionType': 'none'}
    });
    socket.on('getAllPolls', (allPolls) {
      pollsListController.polls.clear();

      print('allPollssss up');
      for (var poll in allPolls['polls']) {
        print("poll['totalVotes']");
        print(poll['totalVotes']);
        setStateIfMounted(() {
          pollsListController.polls.add(PollsModel.fromJson(poll));
        });
      }
      // socket.close();
    });
  }

  Future<void> votePoll(PollsModel poll, Option option) async {
    socket.emit('pollReaction', {
      'pollReaction': {
        'reactionType': 'vote',
        'option': option.option,
        'user_id': user.id,
        'poll_id': poll.id,
      }
    }); //sends data to back
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
        drawer: MyDrawer(),
        appBar: MyAppMenuBar(title: 'Polls'),
        body: loading
            ? buildSkeleton()
            : Obx(
                () => pollsListController.polls.length == 0
                    ? NoItemsWidget(message: 'No available polls now')
                    : ListView.builder(
                        itemCount: pollsListController.polls.length,
                        shrinkWrap: true,
                        padding: EdgeInsets.only(top: 16),
                        physics: ScrollPhysics(),
                        itemBuilder: (context, index) {
                          if (pollsListController.polls.length < 1) {
                            return Chat().buildNoChats("No Polls", size);
                          } else {
                            return Container(
                              child:
                                  buildPoll(pollsListController.polls[index]),
                            );
                          }
                        },
                      ),
              ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            MyNavigate.navigatejustpush(AddPoll(), context);
          },
          backgroundColor: Colors.transparent,
          child: Container(
            width: 60,
            height: 60,
            padding: EdgeInsets.all(15),
            child: Icon(IconlyBold.paper_plus),
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(colors: myblueGradientTransparent)),
          ),
        ));
  }

  Widget buildPoll(PollsModel poll) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Container(
            padding: EdgeInsets.all(10),
            margin: EdgeInsets.symmetric(
              vertical: 4,
            ),
            width: double.infinity,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                    colors: mysocialblueGradient, begin: Alignment.topCenter)),
            child: Wrap(
              children: [
                Center(child: Constants.myText(poll.question!, type: 'Big')),
                Container(
                    height: 300,
                    constraints: BoxConstraints(minHeight: 230),
                    child: buildOptionsList(poll)),
                Text('Total Votes:${poll.totalVotes}')
              ],
            ),
          ),
        ),
        Align(
          alignment: Alignment(-1, 0),
          child: ProfileUserWidget(
            userId: poll.user_id,
            subTitle: poll.createAt,
          ),
        )
      ],
    );
  }

  Widget buildOptionsList(PollsModel poll) {
    int totalVotes = int.parse(poll.totalVotes!);
    return ListView.builder(
      itemCount: poll.options.length,
      itemBuilder: (context, index) {
        bool hasVoted = poll.options[index].votes.contains(user.id);
        int optionVotes = poll.options[index].votes.length;
        double percentage =
            totalVotes > 0 ? (optionVotes / totalVotes) * 100 : 0;
        // print('poll options');
        // print(poll.options[index].votes);
        return GestureDetector(
          onTap: () {
            votePoll(poll, poll.options[index]);
          },
          child: Stack(
            children: [
              Container(
                height: 60,
                padding: EdgeInsets.symmetric(vertical: 25, horizontal: 10),
                width: size(context).width,
                margin: EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10)),
              ),
              Container(
                height: 60,
                width: size(context).width * percentage / 100,
                padding: EdgeInsets.symmetric(vertical: 25, horizontal: 10),
                margin: EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: hasVoted
                          ? myblueGradient
                          : [Colors.transparent, Colors.transparent],
                    ),
                    borderRadius: BorderRadius.horizontal(
                        left: Radius.circular(10),
                        right: Radius.circular(percentage == 100.0 ? 10 : 0))),
              ),
              Align(
                  alignment: Alignment.center,
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 17, horizontal: 20),
                    width: size(context).width,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Constants.myText(poll.options[index].option['value'],
                            color: hasVoted ? Colors.white : null),
                        if (hasVoted)
                          Constants.myText(
                            '${percentage.toStringAsFixed(1)}%',
                          ),
                      ],
                    ),
                  )),
            ],
          ),
        );
      },
    );
  }

  ListView buildSkeleton() {
    return ListView.builder(
        itemCount: 5,
        itemBuilder: (context, index) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 8.0, right: 8),
                child: Container(
                  height: 230,
                  margin: EdgeInsets.only(bottom: 10, top: 10),
                  width: double.infinity,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: LinearGradient(
                          colors: mysocialblueGradient,
                          begin: Alignment.topCenter)),
                  child: Column(
                    children: [],
                  ),
                ),
              ),
              Align(
                alignment: Alignment(-1, 0),
                child: ProfileUserWidget(
                  userId: '',
                  isUserSubtitle: true,
                  comment: 'course.title',
                  subTitle: 'course.postedOn',
                ),
              )
            ],
          );
        });
  }
}
