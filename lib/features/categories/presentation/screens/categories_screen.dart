import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notimoni/core/theme/app_colors.dart';
import 'package:notimoni/features/categories/domain/entities/category.dart';
import 'package:notimoni/features/categories/presentation/bloc/categories_bloc.dart';
import 'package:notimoni/features/categories/presentation/widgets/add_cat_comp.dart';
import 'package:notimoni/features/transactions/presentation/bloc/transaction_bloc.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});
  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {

   final PageController _controller = PageController();
  int currentPage = 0;
  /// 🔥 ETAT LOCAL (ICI !!!)
  String selectedType = 'expense';

  @override
  void initState() {
    super.initState();
    final bloc = context.read<CategoriesBloc>();

  if (bloc.state.items.isEmpty) {
    bloc.add(const CategoriesLoadRequested());
  }

  _controller.addListener(() {
    final page = _controller.page?.round() ?? 0;
    if (page != currentPage) {
      setState(() => currentPage = page);
    }
  });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<CategoriesBloc, CategoriesState>(
        builder: (_, state) {
           if (state.status == CategoriesStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == CategoriesStatus.failure) {
            return Center(child: Text(state.message ?? 'Erreur'));
          }

          // final List<Category> categories = state.items;
          final List<Category> categories = state.items
          .where((c) => c.type==selectedType)
          .toList();

          final int pageCount = (categories.length / 6).ceil();

          return SafeArea(
            child: Stack(
              children: [
                // Generated code for this Row Widget...
                // tabs
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0, 20, 0, 0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        // width: 250,
                        decoration: BoxDecoration(
                          color: AppColors.action.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(1000),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(5),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              InkWell(
                                onTap: () {
                                  setState(() {
                                    selectedType = 'expense';
                                  });
                                },
                                child: Expanded(
                                  child: Container(
                                    width: 100,
                                    decoration: BoxDecoration(
                                      // color: AppColors.action,
                                      gradient: selectedType == 'expense' ? LinearGradient(
                                        colors: [
                                          AppColors.action,
                                          AppColors.action.withValues(alpha: 0.5),
                                        ],
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                      ):null,
                                      borderRadius: BorderRadius.circular(1000),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(0, 7, 0, 7),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            'DÉPENSES',
                                            style: TextStyle(
                                                  color: Colors.white70,
                                                  fontSize: 11,
                                                  letterSpacing: 0.0,
                                                  fontWeight: selectedType == 'expense' ? FontWeight.w900 : FontWeight.w900,
                                                  
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  setState(() {
                                    selectedType = 'income';
                                  });
                                },
                                child: Expanded(
                                  child: Container(
                                    width: 100,
                                    decoration: BoxDecoration(
                                     gradient: selectedType == 'income' ? LinearGradient(
                                        colors: [
                                          AppColors.action,
                                          AppColors.action.withValues(alpha: 0.5),
                                        ],
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                      ):null,
                                      borderRadius: BorderRadius.circular(1000),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(0, 7, 0, 7),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            'ENTREES',
                                            style: TextStyle(
                                                  color: Colors.white70,
                                                  fontSize: 11,
                                                  letterSpacing: 0.0,
                                                  fontWeight: selectedType == 'income' ? FontWeight.w900 : FontWeight.w600,
                                                  
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),


                // liste categories
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0, 90, 0, 0),
                  child: RefreshIndicator(
                    onRefresh: () async {
                        context.read<CategoriesBloc>().add(const CategoriesLoadRequested());
                      },
                    
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                    
                           // liste categories par defaut
                          Column(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children:[
                               Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(20, 0, 0, 0),
                                  child: Text(
                                    'Catégories par défaut',
                                    style: Theme.of(context).textTheme.titleLarge,
                                  ),
                                ),
                    
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(20, 20, 20, 20),
                                  child: Container(
                                    width: double.infinity,
                                    height: 220,
                                    child:Stack(
                                      children:[
                                        Padding(
                                          padding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 10),
                                          child:
                                          
                                          PageView.builder(
                                            controller: _controller,
                                            itemCount: pageCount,
                                            itemBuilder: (context, pageIndex) {
                    
                                              final start = pageIndex * 6;
                                              final end = (start + 6 > categories.length)
                                                  ? categories.length
                                                  : start + 6;
                    
                                              final pageItems = categories.sublist(start, end);
                    
                                              return GridView.builder(
                                                padding: const EdgeInsets.symmetric(horizontal: 20),
                                                physics: const NeverScrollableScrollPhysics(),
                                                itemCount: pageItems.length,
                                                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                                  crossAxisCount: 3,
                                                  crossAxisSpacing: 10,
                                                  mainAxisSpacing: 10,
                                                  childAspectRatio: 1,
                                                ),
                                                itemBuilder: (_, index) {
                                                  final cat = pageItems[index];
                                                  return CatComp(category: cat);
                                                },
                                              );
                                            },
                                          ),
                    
                    
                                        )
                                      ]
                                    )
                                  ),
                                  ),
                    
                                  // const SizedBox(height: 5),
                                  Center(
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: List.generate(
                                        pageCount,
                                        (index) => _buildDot(index),
                                      ),
                                    ),
                                  ),
                            ]
                          ),
                    
                           // liste categories ajoutées
                          Column(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children:[]
                          ),
                        ],
                      ),
                    ),
                  ),
                )
                
              ],
            )
            
            // ListView.builder(
            //   padding: const EdgeInsets.all(16),
            //   itemCount: state.categories.length,
            //   itemBuilder: (_, i) {
            //     final category = state.categories[i];
            //     final keywords = state.categoryKeywords[category] ?? [];
            //     return Card(
            //       child: ListTile(
            //         title: Text(category),
            //         subtitle: Text(keywords.join(', ')),
            //       ),
            //     );
            //   },
            // ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          print('Clic pour modal');
           showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor:Colors.transparent,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
              ),
              builder: (context) {
                return Container(
                  height: 300,
                  child: const AddCatComp());
              },
            );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  /// ========= DOT ITEM =========
  Widget _buildDot(int index) {
    final isActive = index == currentPage;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 8,
      width: isActive ? 20 : 8,
      decoration: BoxDecoration(
        color: isActive ? AppColors.action : Colors.grey.shade400,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}




/// ========= ITEM =========
class CatComp extends StatelessWidget {
  final Category category;

  const CatComp({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            category.iconUrl.isNotEmpty
                ? Image.network(
                    category.iconUrl,
                    width: 40,
                    height: 40,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.category),
                  )
                : const Icon(Icons.category, size: 40),

            const SizedBox(height: 5),

            Text(
              category.label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ],
        ),
      ),
    );
  }
}

  // Future<void> _showAddCategory(BuildContext context) async {
  //   final nameCtrl = TextEditingController();
  //   final keywordCtrl = TextEditingController();
  //   await showDialog<void>(
  //     context: context,
  //     builder: (ctx) => AlertDialog(
  //       title: const Text('Nouvelle categorie'),
  //       content: Column(
  //         mainAxisSize: MainAxisSize.min,
  //         children: [
  //           TextField(
  //             controller: nameCtrl,
  //             decoration: const InputDecoration(labelText: 'Nom'),
  //           ),
  //           TextField(
  //             controller: keywordCtrl,
  //             decoration: const InputDecoration(
  //               labelText: 'Mots-cles (separes par virgule)',
  //             ),
  //           ),
  //         ],
  //       ),
  //       actions: [
  //         TextButton(
  //           onPressed: () => Navigator.pop(ctx),
  //           child: const Text('Annuler'),
  //         ),
  //         FilledButton(
  //           onPressed: () {
  //             context.read<TransactionBloc>().add(
  //               AddCategoryEvent(
  //                 name: nameCtrl.text.trim(),
  //                 keywords: keywordCtrl.text
  //                     .split(',')
  //                     .map((e) => e.trim())
  //                     .toList(),
  //               ),
  //             );
  //             Navigator.pop(ctx);
  //           },
  //           child: const Text('Ajouter'),
  //         ),
  //       ],
  //     ),
  //   );
  // }