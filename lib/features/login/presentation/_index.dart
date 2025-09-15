// package related
// ignore: invalid_export_of_internal_element
export 'package:ds_ver2/app/common/build_packages.dart';
export 'package:ds_ver2/app/common/packages.dart';

// router
export 'package:ds_ver2/app/router/public.dart';

// core - auth
export 'package:ds_ver2/core/auth/presentation/public.dart';
export 'package:ds_ver2/core/auth/domain/public.dart';

// core - user
export 'package:ds_ver2/core/auth/domain/entities/user.dart';

// domain
export 'package:ds_ver2/features/login/domain/public.dart';

// providers
export 'package:ds_ver2/features/login/providers/providers.dart';

// presentation
export 'package:ds_ver2/features/login/presentation/public.dart'
    show
        LoginState,
        loginPageControllerProvider,
        LoginPageController,
        EMAIL_ERROR_TEXT,
        PWD_ERROR_TEXT;

// consts
// export 'package:ds_ver2/features/login/presentation/consts/consts.dart';

export 'package:ds_ver2/core/snackbar/public.dart';
