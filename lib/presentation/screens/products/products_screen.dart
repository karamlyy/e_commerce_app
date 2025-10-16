
import 'package:e_commerce_app/core/services/auth_service.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../widgets/product_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/service_locator.dart';
import '../../../data/repositories/product_repository.dart';
import '../../../models/product.dart';
import '../../bloc/products/products_bloc.dart';
import '../../routes/app_router.dart';
import '../../bloc/wishlist/wishlist_bloc.dart';
import '../../theme/uicolor.dart';
import '../../widgets/primary_text.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: <BlocProvider<dynamic>>[
        BlocProvider<ProductsBloc>(
          create: (_) =>
              ProductsBloc(serviceLocator<ProductRepository>())..add(const ProductsRefreshed()),
        ),
      ],
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          titleSpacing: 24,

          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PrimaryText('Welcome,', size: 24, weight: FontWeight.w600),
              PrimaryText('Username', size: 24, weight: FontWeight.w600),
            ],
          ),
          actions: [
            Padding(
              padding: EdgeInsets.only(right: 24.0.w),
              child: GestureDetector(
                onTap: () async {
                  AuthService.logout();
                  if(context.mounted) {
                    context.go(AppRouter.login);
                  }
                },
                child: Container(
                  width: 32.w,
                  height: 32.h,
                  decoration: BoxDecoration(
                    color: UIColor.iconBg,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Icon(Icons.logout, color: UIColor.brand, size: 18.w,),
                ),
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: BlocBuilder<ProductsBloc, ProductsState>(
            builder: (BuildContext context, ProductsState state) {
              if (state.items.isEmpty && state.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              return NotificationListener<ScrollNotification>(
                onNotification: (ScrollNotification n) {
                  if (n.metrics.pixels >= n.metrics.maxScrollExtent - 200 &&
                      !state.isLoading) {
                    context.read<ProductsBloc>().add(
                      const ProductsNextPageRequested(),
                    );
                  }
                  return false;
                },
                child: RefreshIndicator(
                  onRefresh: () async => context.read<ProductsBloc>().add(
                    const ProductsRefreshed(),
                  ),
                  child: CustomScrollView(
                    slivers: [
                      const SliverToBoxAdapter(
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(24, 32, 24, 12),
                          child: PrimaryText(
                            'Fake Store',
                            size: 28,
                          ),
                        ),
                      ),
                      SliverList.builder(
                        itemCount: state.items.length + (state.isLoading ? 1 : 0),
                        itemBuilder: (BuildContext context, int index) {
                          if (index >= state.items.length) {
                            return const Padding(
                              padding: EdgeInsets.all(16),
                              child: Center(child: CircularProgressIndicator()),
                            );
                          }
                          final Product product = state.items[index];
                          final List<Product> favs = context.watch<WishlistBloc>().state.items;
                          final bool isFav = favs.any(
                            (Product p) => p.id == product.id,
                          );
                          return Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 24.w,
                              vertical: 8.h,
                            ),
                            child: ProductCard(
                              product: product,
                              isFavorite: isFav,
                              onTap: () => context.go('/home/details/${product.id}'),
                              onFavoritePressed: () {
                                final WishlistBloc bloc = context.read<WishlistBloc>();
                                if (isFav) {
                                  bloc.add(WishlistItemRemoved(product));
                                } else {
                                  bloc.add(WishlistItemAdded(product));
                                }
                              },
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
