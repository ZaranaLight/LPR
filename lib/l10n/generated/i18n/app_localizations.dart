import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'i18n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @hotDeal.
  ///
  /// In en, this message translates to:
  /// **'Hot Deal'**
  String get hotDeal;

  /// No description provided for @wishlist.
  ///
  /// In en, this message translates to:
  /// **'Wishlist'**
  String get wishlist;

  /// No description provided for @cart.
  ///
  /// In en, this message translates to:
  /// **'Cart'**
  String get cart;

  /// No description provided for @me.
  ///
  /// In en, this message translates to:
  /// **'Me'**
  String get me;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @backToTop.
  ///
  /// In en, this message translates to:
  /// **'Back To Top'**
  String get backToTop;

  /// No description provided for @signInForFreeShipping.
  ///
  /// In en, this message translates to:
  /// **'Sign in for FREE Shipping 🚚'**
  String get signInForFreeShipping;

  /// No description provided for @doNotHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get doNotHaveAnAccount;

  /// No description provided for @createAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get createAnAccount;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// No description provided for @chosenForYou.
  ///
  /// In en, this message translates to:
  /// **'Chosen For You'**
  String get chosenForYou;

  /// No description provided for @newArrivals.
  ///
  /// In en, this message translates to:
  /// **'New Arrivals'**
  String get newArrivals;

  /// No description provided for @showMore.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get showMore;

  /// No description provided for @bestSellers.
  ///
  /// In en, this message translates to:
  /// **'Best Sellers'**
  String get bestSellers;

  /// No description provided for @featuredBrands.
  ///
  /// In en, this message translates to:
  /// **'Featured Brands'**
  String get featuredBrands;

  /// No description provided for @hotDeals.
  ///
  /// In en, this message translates to:
  /// **'Hot Deals'**
  String get hotDeals;

  /// No description provided for @needTheGuidance.
  ///
  /// In en, this message translates to:
  /// **'Need the guidance?'**
  String get needTheGuidance;

  /// No description provided for @showAll.
  ///
  /// In en, this message translates to:
  /// **'Show All'**
  String get showAll;

  /// No description provided for @fromOurBlog.
  ///
  /// In en, this message translates to:
  /// **'From our Blog'**
  String get fromOurBlog;

  /// No description provided for @visitOurBlog.
  ///
  /// In en, this message translates to:
  /// **'Visit our blog'**
  String get visitOurBlog;

  /// No description provided for @allThingsSkincareEverythingYouNeedToKnowAboutKBeauty.
  ///
  /// In en, this message translates to:
  /// **'All things Skincare – Everything you need to know about K-Beauty!'**
  String get allThingsSkincareEverythingYouNeedToKnowAboutKBeauty;

  /// No description provided for @readOnOurBlog.
  ///
  /// In en, this message translates to:
  /// **'Read on our blog'**
  String get readOnOurBlog;

  /// No description provided for @ratings.
  ///
  /// In en, this message translates to:
  /// **'ratings'**
  String get ratings;

  /// No description provided for @loves.
  ///
  /// In en, this message translates to:
  /// **'loves'**
  String get loves;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @ingredients.
  ///
  /// In en, this message translates to:
  /// **'Ingredients'**
  String get ingredients;

  /// No description provided for @howToUse.
  ///
  /// In en, this message translates to:
  /// **'How to use'**
  String get howToUse;

  /// No description provided for @shippingAndHandling.
  ///
  /// In en, this message translates to:
  /// **'Shipping & Handling'**
  String get shippingAndHandling;

  /// No description provided for @similarProducts.
  ///
  /// In en, this message translates to:
  /// **'Similar Products'**
  String get similarProducts;

  /// No description provided for @ratingsAndReviews.
  ///
  /// In en, this message translates to:
  /// **'Ratings & Reviews'**
  String get ratingsAndReviews;

  /// No description provided for @writeAReview.
  ///
  /// In en, this message translates to:
  /// **'Write a review'**
  String get writeAReview;

  /// No description provided for @summary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get summary;

  /// No description provided for @reviews.
  ///
  /// In en, this message translates to:
  /// **'reviews'**
  String get reviews;

  /// No description provided for @productReviewsAreManagedByAThirdPartyToVerifyAuthenticityAndComplianceWithOur.
  ///
  /// In en, this message translates to:
  /// **'Product reviews are managed by a third party to verify authenticity and compliance with our'**
  String
      get productReviewsAreManagedByAThirdPartyToVerifyAuthenticityAndComplianceWithOur;

  /// No description provided for @ratingsAndReviewsGuidelines.
  ///
  /// In en, this message translates to:
  /// **'Ratings & Reviews Guidelines'**
  String get ratingsAndReviewsGuidelines;

  /// No description provided for @aboutTheBrand.
  ///
  /// In en, this message translates to:
  /// **'About the Brand'**
  String get aboutTheBrand;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @tags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get tags;

  /// No description provided for @sku.
  ///
  /// In en, this message translates to:
  /// **'SKU'**
  String get sku;

  /// No description provided for @outOfStockCap.
  ///
  /// In en, this message translates to:
  /// **'OUT OF STOCK'**
  String get outOfStockCap;

  /// No description provided for @outOfStock.
  ///
  /// In en, this message translates to:
  /// **'Out of Stock'**
  String get outOfStock;

  /// No description provided for @viewingOfReviews.
  ///
  /// In en, this message translates to:
  /// **'Viewing {number} of {total} reviews'**
  String viewingOfReviews(Object number, Object total);

  /// No description provided for @verifiedPurchase.
  ///
  /// In en, this message translates to:
  /// **'Verified Purchase'**
  String get verifiedPurchase;

  /// No description provided for @recommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get recommended;

  /// No description provided for @addToBasketCap.
  ///
  /// In en, this message translates to:
  /// **'ADD TO BASKET'**
  String get addToBasketCap;

  /// No description provided for @addToBasket.
  ///
  /// In en, this message translates to:
  /// **'Add to Basket'**
  String get addToBasket;

  /// No description provided for @newCap.
  ///
  /// In en, this message translates to:
  /// **'NEW'**
  String get newCap;

  /// No description provided for @size.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get size;

  /// No description provided for @viewMoreFrom.
  ///
  /// In en, this message translates to:
  /// **'View more from {brand}'**
  String viewMoreFrom(Object brand);

  /// No description provided for @rateAndReviewCp.
  ///
  /// In en, this message translates to:
  /// **'RATE & REVIEW'**
  String get rateAndReviewCp;

  /// No description provided for @rateThisProduct.
  ///
  /// In en, this message translates to:
  /// **'Rate this product'**
  String get rateThisProduct;

  /// No description provided for @heading.
  ///
  /// In en, this message translates to:
  /// **'Heading'**
  String get heading;

  /// No description provided for @writeAHeadingForYourReview.
  ///
  /// In en, this message translates to:
  /// **'Write a heading for your review'**
  String get writeAHeadingForYourReview;

  /// No description provided for @review.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get review;

  /// No description provided for @writeYourReview.
  ///
  /// In en, this message translates to:
  /// **'Write your review'**
  String get writeYourReview;

  /// No description provided for @numCharacters.
  ///
  /// In en, this message translates to:
  /// **'{count} characters'**
  String numCharacters(Object count);

  /// No description provided for @min50Characters.
  ///
  /// In en, this message translates to:
  /// **'Min. 50 Characters'**
  String get min50Characters;

  /// No description provided for @min100Characters.
  ///
  /// In en, this message translates to:
  /// **'Min. 100 Characters'**
  String get min100Characters;

  /// No description provided for @min250Characters.
  ///
  /// In en, this message translates to:
  /// **'Min. 250 Characters'**
  String get min250Characters;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @pleaseSelectARating.
  ///
  /// In en, this message translates to:
  /// **'Please select a rating'**
  String get pleaseSelectARating;

  /// No description provided for @reviewMustBeAtLeast50CharactersLong.
  ///
  /// In en, this message translates to:
  /// **'Review must be at least 50 characters long'**
  String get reviewMustBeAtLeast50CharactersLong;

  /// No description provided for @shippingAndDeliveryBasket.
  ///
  /// In en, this message translates to:
  /// **'Shipping and Delivery Basket ({count})'**
  String shippingAndDeliveryBasket(Object count);

  /// No description provided for @freeReturnsOnAllPurchases.
  ///
  /// In en, this message translates to:
  /// **'Free returns on all purchases*'**
  String get freeReturnsOnAllPurchases;

  /// No description provided for @getItShipped.
  ///
  /// In en, this message translates to:
  /// **'Get It Shipped ({count})'**
  String getItShipped(Object count);

  /// No description provided for @youNowQualifyFor.
  ///
  /// In en, this message translates to:
  /// **'You now qualify for'**
  String get youNowQualifyFor;

  /// No description provided for @freeStandardShipping.
  ///
  /// In en, this message translates to:
  /// **'FREE Standard Shipping.'**
  String get freeStandardShipping;

  /// No description provided for @moveToLoves.
  ///
  /// In en, this message translates to:
  /// **'Move to loves'**
  String get moveToLoves;

  /// No description provided for @subtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get subtotal;

  /// No description provided for @estimatedTax.
  ///
  /// In en, this message translates to:
  /// **'Estimated Tax'**
  String get estimatedTax;

  /// No description provided for @freeCap.
  ///
  /// In en, this message translates to:
  /// **'FREE'**
  String get freeCap;

  /// No description provided for @estimatedTotal.
  ///
  /// In en, this message translates to:
  /// **'Estimated Total'**
  String get estimatedTotal;

  /// No description provided for @shippingAndTaxesCalculatedDuringCheckout.
  ///
  /// In en, this message translates to:
  /// **'Shipping and taxes calculated during checkout.'**
  String get shippingAndTaxesCalculatedDuringCheckout;

  /// No description provided for @supportedPaymentMethods.
  ///
  /// In en, this message translates to:
  /// **'Supported Payment Methods'**
  String get supportedPaymentMethods;

  /// No description provided for @somePaymentMethodsMayNotBeAvailableForCertainItemsOrFulfillmentMethods.
  ///
  /// In en, this message translates to:
  /// **'*Some payment methods may not be available for certain items or fulfillment methods.'**
  String
      get somePaymentMethodsMayNotBeAvailableForCertainItemsOrFulfillmentMethods;

  /// No description provided for @haveAPromoCode.
  ///
  /// In en, this message translates to:
  /// **'Have a promo code?'**
  String get haveAPromoCode;

  /// No description provided for @enterCouponCode.
  ///
  /// In en, this message translates to:
  /// **'Enter coupon code'**
  String get enterCouponCode;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @shippingAndHandling2.
  ///
  /// In en, this message translates to:
  /// **'Shipping and Handling'**
  String get shippingAndHandling2;

  /// No description provided for @freeReturns.
  ///
  /// In en, this message translates to:
  /// **'Free Returns'**
  String get freeReturns;

  /// No description provided for @returnProductsForFREE.
  ///
  /// In en, this message translates to:
  /// **'Return Products for FREE'**
  String get returnProductsForFREE;

  /// No description provided for @learnMore.
  ///
  /// In en, this message translates to:
  /// **'Learn more'**
  String get learnMore;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get gotIt;

  /// No description provided for @yourBasketIsCurrentlyEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your basket is currently empty.'**
  String get yourBasketIsCurrentlyEmpty;

  /// No description provided for @shopNow.
  ///
  /// In en, this message translates to:
  /// **'Shop Now'**
  String get shopNow;

  /// No description provided for @checkout.
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get checkout;

  /// No description provided for @couponCodeIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Coupon code is required'**
  String get couponCodeIsRequired;

  /// No description provided for @filters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filters;

  /// No description provided for @sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort By'**
  String get sortBy;

  /// No description provided for @rating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get rating;

  /// No description provided for @brand.
  ///
  /// In en, this message translates to:
  /// **'Brand'**
  String get brand;

  /// No description provided for @priceRange.
  ///
  /// In en, this message translates to:
  /// **'Price Range'**
  String get priceRange;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get clearAll;

  /// No description provided for @showResults.
  ///
  /// In en, this message translates to:
  /// **'Show Results'**
  String get showResults;

  /// No description provided for @loadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get loadMore;

  /// No description provided for @searchBrand.
  ///
  /// In en, this message translates to:
  /// **'Search Brand'**
  String get searchBrand;

  /// No description provided for @min.
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get min;

  /// No description provided for @max.
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get max;

  /// No description provided for @accountInformation.
  ///
  /// In en, this message translates to:
  /// **'Account Information'**
  String get accountInformation;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @invalidPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Invalid phone number'**
  String get invalidPhoneNumber;

  /// No description provided for @recentOrders.
  ///
  /// In en, this message translates to:
  /// **'Recent Orders'**
  String get recentOrders;

  /// No description provided for @rewards.
  ///
  /// In en, this message translates to:
  /// **'Rewards'**
  String get rewards;

  /// No description provided for @addresses.
  ///
  /// In en, this message translates to:
  /// **'Addresses'**
  String get addresses;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get signOut;

  /// No description provided for @na.
  ///
  /// In en, this message translates to:
  /// **'N/A'**
  String get na;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get firstName;

  /// No description provided for @firstNameIsRequired.
  ///
  /// In en, this message translates to:
  /// **'First Name is required'**
  String get firstNameIsRequired;

  /// No description provided for @lastName.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get lastName;

  /// No description provided for @lastNameIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Last Name is required'**
  String get lastNameIsRequired;

  /// No description provided for @middleName.
  ///
  /// In en, this message translates to:
  /// **'Middle Name'**
  String get middleName;

  /// No description provided for @updateProfile.
  ///
  /// In en, this message translates to:
  /// **'Update Profile'**
  String get updateProfile;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid email'**
  String get invalidEmail;

  /// No description provided for @updateEmail.
  ///
  /// In en, this message translates to:
  /// **'Update Email'**
  String get updateEmail;

  /// No description provided for @updatePhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Update Phone Number'**
  String get updatePhoneNumber;

  /// No description provided for @updatePassword.
  ///
  /// In en, this message translates to:
  /// **'Update Password'**
  String get updatePassword;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get currentPassword;

  /// No description provided for @currentPasswordIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Current password is required'**
  String get currentPasswordIsRequired;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPassword;

  /// No description provided for @newPasswordIsRequired.
  ///
  /// In en, this message translates to:
  /// **'New password is required'**
  String get newPasswordIsRequired;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @required.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get required;

  /// No description provided for @pleaseConfirmYourNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your new password'**
  String get pleaseConfirmYourNewPassword;

  /// No description provided for @passwordsDonNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords don\'t match'**
  String get passwordsDonNotMatch;

  /// No description provided for @savedAddresses.
  ///
  /// In en, this message translates to:
  /// **'Saved Addresses'**
  String get savedAddresses;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @defaultShippingAddress.
  ///
  /// In en, this message translates to:
  /// **'Default shipping address'**
  String get defaultShippingAddress;

  /// No description provided for @addAddress.
  ///
  /// In en, this message translates to:
  /// **'Add Address'**
  String get addAddress;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// No description provided for @streetAddress.
  ///
  /// In en, this message translates to:
  /// **'Street Address'**
  String get streetAddress;

  /// No description provided for @state.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get state;

  /// No description provided for @zipCode.
  ///
  /// In en, this message translates to:
  /// **'Zip Code'**
  String get zipCode;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @setAsDefaultShippingAddress.
  ///
  /// In en, this message translates to:
  /// **'Set as default shipping address'**
  String get setAsDefaultShippingAddress;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @zipCodeMustBeAtLeastSixDigitsLong.
  ///
  /// In en, this message translates to:
  /// **'Zip code must be at least 6 digits long'**
  String get zipCodeMustBeAtLeastSixDigitsLong;

  /// No description provided for @yourOrders.
  ///
  /// In en, this message translates to:
  /// **'Your Orders'**
  String get yourOrders;

  /// No description provided for @orders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get orders;

  /// No description provided for @notYetShipped.
  ///
  /// In en, this message translates to:
  /// **'Not Yet Shipped'**
  String get notYetShipped;

  /// No description provided for @cancelledOrders.
  ///
  /// In en, this message translates to:
  /// **'Cancelled Orders'**
  String get cancelledOrders;

  /// No description provided for @orderPlacedIn.
  ///
  /// In en, this message translates to:
  /// **'{count} order placed in'**
  String orderPlacedIn(Object count);

  /// No description provided for @order.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get order;

  /// No description provided for @viewOrder.
  ///
  /// In en, this message translates to:
  /// **'View Order'**
  String get viewOrder;

  /// No description provided for @orderPlacedCap.
  ///
  /// In en, this message translates to:
  /// **'ORDER PLACED'**
  String get orderPlacedCap;

  /// No description provided for @totalCap.
  ///
  /// In en, this message translates to:
  /// **'TOTAL'**
  String get totalCap;

  /// No description provided for @shipToCap.
  ///
  /// In en, this message translates to:
  /// **'SHIP TO'**
  String get shipToCap;

  /// No description provided for @pendingPaymentCap.
  ///
  /// In en, this message translates to:
  /// **'PENDING PAYMENT'**
  String get pendingPaymentCap;

  /// No description provided for @packageWillBeHandedToResident.
  ///
  /// In en, this message translates to:
  /// **'Package will be handed to resident'**
  String get packageWillBeHandedToResident;

  /// No description provided for @trackOrder.
  ///
  /// In en, this message translates to:
  /// **'Track Order'**
  String get trackOrder;

  /// No description provided for @variant.
  ///
  /// In en, this message translates to:
  /// **'Variant'**
  String get variant;

  /// No description provided for @defaultText.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get defaultText;

  /// No description provided for @getProductSupport.
  ///
  /// In en, this message translates to:
  /// **'Get Product Support'**
  String get getProductSupport;

  /// No description provided for @writeProductReview.
  ///
  /// In en, this message translates to:
  /// **'Write Product Review'**
  String get writeProductReview;

  /// No description provided for @orderDetails.
  ///
  /// In en, this message translates to:
  /// **'Order Details'**
  String get orderDetails;

  /// No description provided for @orderedOnDate.
  ///
  /// In en, this message translates to:
  /// **'Ordered on {date}'**
  String orderedOnDate(Object date);

  /// No description provided for @shippingAddress.
  ///
  /// In en, this message translates to:
  /// **'Shipping Address'**
  String get shippingAddress;

  /// No description provided for @paymentMethods.
  ///
  /// In en, this message translates to:
  /// **'Payment Methods'**
  String get paymentMethods;

  /// No description provided for @cashOnDelivery.
  ///
  /// In en, this message translates to:
  /// **'Cash on Delivery'**
  String get cashOnDelivery;

  /// No description provided for @pendingCap.
  ///
  /// In en, this message translates to:
  /// **'PENDING'**
  String get pendingCap;

  /// No description provided for @orderSummary.
  ///
  /// In en, this message translates to:
  /// **'Order Summary'**
  String get orderSummary;

  /// No description provided for @itemsSubtotal.
  ///
  /// In en, this message translates to:
  /// **'Items Subtotal'**
  String get itemsSubtotal;

  /// No description provided for @shipping.
  ///
  /// In en, this message translates to:
  /// **'Shipping'**
  String get shipping;

  /// No description provided for @tax.
  ///
  /// In en, this message translates to:
  /// **'Tax'**
  String get tax;

  /// No description provided for @orderTotal.
  ///
  /// In en, this message translates to:
  /// **'Order Total'**
  String get orderTotal;

  /// No description provided for @removeAddress.
  ///
  /// In en, this message translates to:
  /// **'Remove address'**
  String get removeAddress;

  /// No description provided for @areYouSureYouWantToRemoveThisAddress.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to remove this address?'**
  String get areYouSureYouWantToRemoveThisAddress;

  /// No description provided for @areYouSureYouWantToSignOut.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to Sign Out?'**
  String get areYouSureYouWantToSignOut;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @addNewAddress.
  ///
  /// In en, this message translates to:
  /// **'Add new address'**
  String get addNewAddress;

  /// No description provided for @useThisAddress.
  ///
  /// In en, this message translates to:
  /// **'Use this address'**
  String get useThisAddress;

  /// No description provided for @paymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get paymentMethod;

  /// No description provided for @secured.
  ///
  /// In en, this message translates to:
  /// **'Secured'**
  String get secured;

  /// No description provided for @yourAvailableBalance.
  ///
  /// In en, this message translates to:
  /// **'Your available balance'**
  String get yourAvailableBalance;

  /// No description provided for @cashUpiAndCardsAccepted.
  ///
  /// In en, this message translates to:
  /// **'Cash, UPI and Cards accepted.'**
  String get cashUpiAndCardsAccepted;

  /// No description provided for @phonePe.
  ///
  /// In en, this message translates to:
  /// **'Phonepe'**
  String get phonePe;

  /// No description provided for @payUsingPhonePe.
  ///
  /// In en, this message translates to:
  /// **'Pay using Phonepe.'**
  String get payUsingPhonePe;

  /// No description provided for @itemsAndDelivery.
  ///
  /// In en, this message translates to:
  /// **'Items and Delivery'**
  String get itemsAndDelivery;

  /// No description provided for @items.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get items;

  /// No description provided for @delivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get delivery;

  /// No description provided for @enterRewardPoints.
  ///
  /// In en, this message translates to:
  /// **'Enter Reward Points'**
  String get enterRewardPoints;

  /// No description provided for @addAShippingAddress.
  ///
  /// In en, this message translates to:
  /// **'Add a shipping address'**
  String get addAShippingAddress;

  /// No description provided for @placeYourOrder.
  ///
  /// In en, this message translates to:
  /// **'Place your order'**
  String get placeYourOrder;

  /// No description provided for @selectAnAddress.
  ///
  /// In en, this message translates to:
  /// **'Select an address'**
  String get selectAnAddress;

  /// No description provided for @selectPaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Select Payment Method'**
  String get selectPaymentMethod;

  /// No description provided for @useThisPaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Use this payment method'**
  String get useThisPaymentMethod;

  /// No description provided for @shippingTo.
  ///
  /// In en, this message translates to:
  /// **'Shipping to'**
  String get shippingTo;

  /// No description provided for @orderPlacedThankYou.
  ///
  /// In en, this message translates to:
  /// **'Order Placed, Thank You'**
  String get orderPlacedThankYou;

  /// No description provided for @confirmationWillBeSentToYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Confirmation will be sent to your email'**
  String get confirmationWillBeSentToYourEmail;

  /// No description provided for @orderID.
  ///
  /// In en, this message translates to:
  /// **'Order ID'**
  String get orderID;

  /// No description provided for @orderDate.
  ///
  /// In en, this message translates to:
  /// **'Order Date'**
  String get orderDate;

  /// No description provided for @shippingDetails.
  ///
  /// In en, this message translates to:
  /// **'Shipping Details'**
  String get shippingDetails;

  /// No description provided for @paymentInformation.
  ///
  /// In en, this message translates to:
  /// **'Payment Information'**
  String get paymentInformation;

  /// No description provided for @method.
  ///
  /// In en, this message translates to:
  /// **'Method'**
  String get method;

  /// No description provided for @orderItems.
  ///
  /// In en, this message translates to:
  /// **'Order Items'**
  String get orderItems;

  /// No description provided for @continueShopping.
  ///
  /// In en, this message translates to:
  /// **'Continue Shopping'**
  String get continueShopping;

  /// No description provided for @qty.
  ///
  /// In en, this message translates to:
  /// **'Qty'**
  String get qty;

  /// No description provided for @signInOrCreateAnAccountToEnjoyFreeShippingEtc.
  ///
  /// In en, this message translates to:
  /// **'Sign in or create an account to enjoy FREE shipping standard on all orders'**
  String get signInOrCreateAnAccountToEnjoyFreeShippingEtc;

  /// No description provided for @signInWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Sign In With Google'**
  String get signInWithGoogle;

  /// No description provided for @signInWithApple.
  ///
  /// In en, this message translates to:
  /// **'Sign In With Apple'**
  String get signInWithApple;

  /// No description provided for @orContinueWith.
  ///
  /// In en, this message translates to:
  /// **'Or Continue With'**
  String get orContinueWith;

  /// No description provided for @keepMeSignedIn.
  ///
  /// In en, this message translates to:
  /// **'Keep me signed in'**
  String get keepMeSignedIn;

  /// No description provided for @forgotPasswordQuestionSign.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPasswordQuestionSign;

  /// No description provided for @newToBeautyBarn.
  ///
  /// In en, this message translates to:
  /// **'New to Beauty Barn? '**
  String get newToBeautyBarn;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// No description provided for @alreadyHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get alreadyHaveAnAccount;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get forgotPassword;

  /// No description provided for @toHaveYourPasswordResetEnterYourEmailAddressBelowEtc.
  ///
  /// In en, this message translates to:
  /// **'To have your password reset, enter your email address below. We will then send an email containing a link to reset your password.'**
  String get toHaveYourPasswordResetEnterYourEmailAddressBelowEtc;

  /// No description provided for @backToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Back to Sign In'**
  String get backToSignIn;

  /// No description provided for @keepMeSignedInTooltip.
  ///
  /// In en, this message translates to:
  /// **'Selecting this option means you won\'t have to sign in as often on this device. For your security, we recommended only doing this on your personal devices'**
  String get keepMeSignedInTooltip;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPassword;

  /// No description provided for @saleCap.
  ///
  /// In en, this message translates to:
  /// **'SALE'**
  String get saleCap;

  /// No description provided for @noProductsInYourWishList.
  ///
  /// In en, this message translates to:
  /// **'No products in your wish list'**
  String get noProductsInYourWishList;

  /// No description provided for @passwordLengthError.
  ///
  /// In en, this message translates to:
  /// **'Password must be longer than or equal to 8 characters'**
  String get passwordLengthError;

  /// No description provided for @makePayment.
  ///
  /// In en, this message translates to:
  /// **'Make Payment'**
  String get makePayment;

  /// No description provided for @cancelOrder.
  ///
  /// In en, this message translates to:
  /// **'Cancel Order'**
  String get cancelOrder;

  /// No description provided for @areYouSureYouWantToCancelThisOrder.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to cancel this order?'**
  String get areYouSureYouWantToCancelThisOrder;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get cancelled;

  /// No description provided for @orderNote.
  ///
  /// In en, this message translates to:
  /// **'Order Note'**
  String get orderNote;

  /// No description provided for @addAnySpecialInstructionsForYourOrder.
  ///
  /// In en, this message translates to:
  /// **'Add any special instructions for your order...'**
  String get addAnySpecialInstructionsForYourOrder;

  /// No description provided for @numCharactersRemaining.
  ///
  /// In en, this message translates to:
  /// **'{num} characters remaining'**
  String numCharactersRemaining(Object num);

  /// No description provided for @discount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get discount;

  /// No description provided for @appliedCoupons.
  ///
  /// In en, this message translates to:
  /// **'Applied Coupons'**
  String get appliedCoupons;

  /// No description provided for @totalSavings.
  ///
  /// In en, this message translates to:
  /// **'Total Savings'**
  String get totalSavings;

  /// No description provided for @rewardsBazaar.
  ///
  /// In en, this message translates to:
  /// **'Rewards Bazaar'**
  String get rewardsBazaar;

  /// No description provided for @useYourPointsToRedeemItemsSamplesAndMore.
  ///
  /// In en, this message translates to:
  /// **'Use your points to redeem items, samples, and more.'**
  String get useYourPointsToRedeemItemsSamplesAndMore;

  /// No description provided for @youAreAn.
  ///
  /// In en, this message translates to:
  /// **'You\'re an'**
  String get youAreAn;

  /// No description provided for @insiderCap.
  ///
  /// In en, this message translates to:
  /// **'INSIDER'**
  String get insiderCap;

  /// No description provided for @yourPoints.
  ///
  /// In en, this message translates to:
  /// **'Your Points'**
  String get yourPoints;

  /// No description provided for @getRewardsOnEveryPurchases.
  ///
  /// In en, this message translates to:
  /// **'Get rewards on every purchases.'**
  String get getRewardsOnEveryPurchases;

  /// No description provided for @newToRewards.
  ///
  /// In en, this message translates to:
  /// **'New to Rewards'**
  String get newToRewards;

  /// No description provided for @numPoints.
  ///
  /// In en, this message translates to:
  /// **'{num} Points'**
  String numPoints(Object num);

  /// No description provided for @yourRewardBalance.
  ///
  /// In en, this message translates to:
  /// **'Your Reward Balance'**
  String get yourRewardBalance;

  /// No description provided for @rewardTransactionsLog.
  ///
  /// In en, this message translates to:
  /// **'Reward Transactions Log'**
  String get rewardTransactionsLog;

  /// No description provided for @receivedOn.
  ///
  /// In en, this message translates to:
  /// **'Received On'**
  String get receivedOn;

  /// No description provided for @viewCart.
  ///
  /// In en, this message translates to:
  /// **'View Cart'**
  String get viewCart;

  /// No description provided for @appliedPoints.
  ///
  /// In en, this message translates to:
  /// **'Applied Points: {points}'**
  String appliedPoints(Object points);

  /// No description provided for @value.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get value;

  /// No description provided for @rewardPointsNum.
  ///
  /// In en, this message translates to:
  /// **'Reward Points ({points})'**
  String rewardPointsNum(Object points);

  /// No description provided for @myAccount.
  ///
  /// In en, this message translates to:
  /// **'My account'**
  String get myAccount;

  /// No description provided for @yourAccount.
  ///
  /// In en, this message translates to:
  /// **'Your Account'**
  String get yourAccount;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @weAreSorryYouWantedToDeleteYourAccountLetUsKnowWhy.
  ///
  /// In en, this message translates to:
  /// **'We\'re sorry you wanted to delete your account. Let us know why!'**
  String get weAreSorryYouWantedToDeleteYourAccountLetUsKnowWhy;

  /// No description provided for @reason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get reason;

  /// No description provided for @whyDoYouWantToDeleteYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Why do you want to delete your account?'**
  String get whyDoYouWantToDeleteYourAccount;

  /// No description provided for @iWantWoChangeMyEmailOrPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'I want to change my email or phone number'**
  String get iWantWoChangeMyEmailOrPhoneNumber;

  /// No description provided for @iWantToEditMyAccountsReviewsOrPurchaseHistory.
  ///
  /// In en, this message translates to:
  /// **'I want to edit my account\'s reviews or purchase history'**
  String get iWantToEditMyAccountsReviewsOrPurchaseHistory;

  /// No description provided for @iDoNotWantToContinueUsingBeautyBarn.
  ///
  /// In en, this message translates to:
  /// **'I don\'t want to continue using BeautyBarn'**
  String get iDoNotWantToContinueUsingBeautyBarn;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @choose.
  ///
  /// In en, this message translates to:
  /// **'Choose'**
  String get choose;

  /// No description provided for @weAreSorryThatYouStillChoseToDeleteYourAccount.
  ///
  /// In en, this message translates to:
  /// **'We are sorry that you still chose to Delete your account.'**
  String get weAreSorryThatYouStillChoseToDeleteYourAccount;

  /// No description provided for @pleaseReadOurPoliciesAndTermsCarefullyBeforeDeleting.
  ///
  /// In en, this message translates to:
  /// **'Please read our policies and terms carefully before deleting.'**
  String get pleaseReadOurPoliciesAndTermsCarefullyBeforeDeleting;

  /// No description provided for @yourPostsWillBeDeletedAndCannotBeRecovered.
  ///
  /// In en, this message translates to:
  /// **'Your posts will be deleted and cannot be recovered.'**
  String get yourPostsWillBeDeletedAndCannotBeRecovered;

  /// No description provided for @yourCommentsWillBeDeletedAndCannotBeRecovered.
  ///
  /// In en, this message translates to:
  /// **'Your comments will be deleted and cannot be recovered'**
  String get yourCommentsWillBeDeletedAndCannotBeRecovered;

  /// No description provided for @ordersMustBeCompletedPriorToAccountDeletion.
  ///
  /// In en, this message translates to:
  /// **'Orders must be completed prior to account deletion'**
  String get ordersMustBeCompletedPriorToAccountDeletion;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @areYouSureYouWantToDeleteYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete your account?'**
  String get areYouSureYouWantToDeleteYourAccount;

  /// No description provided for @checkTheBoxBelowIfYouAreSureYouWantToDelete.
  ///
  /// In en, this message translates to:
  /// **'Check the box below if you are sure you want to delete'**
  String get checkTheBoxBelowIfYouAreSureYouWantToDelete;

  /// No description provided for @iDefinitelyWantToDeleteMyBeautyBarnAccount.
  ///
  /// In en, this message translates to:
  /// **'I definitely want to delete my BeautyBarn account'**
  String get iDefinitelyWantToDeleteMyBeautyBarnAccount;

  /// No description provided for @enterVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Enter verification code'**
  String get enterVerificationCode;

  /// No description provided for @toVerifyTheEmailIsYoursEnterThe6DigitCodeJustSentTo.
  ///
  /// In en, this message translates to:
  /// **'To verify the email is yours, enter the 6-digit code just sent to'**
  String get toVerifyTheEmailIsYoursEnterThe6DigitCodeJustSentTo;

  /// No description provided for @getBackOtp.
  ///
  /// In en, this message translates to:
  /// **'Get back OTP?'**
  String get getBackOtp;

  /// No description provided for @resendCap.
  ///
  /// In en, this message translates to:
  /// **'RESEND'**
  String get resendCap;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @deleteAccountSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Delete account successfully'**
  String get deleteAccountSuccessfully;

  /// No description provided for @deleteAccountSuccessfullyContentText.
  ///
  /// In en, this message translates to:
  /// **'Thank you for accompanying BeautyBarn. We will miss you very much. Don\'t forget BeautyBarn is always here when you need us.'**
  String get deleteAccountSuccessfullyContentText;

  /// No description provided for @complete.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get complete;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
