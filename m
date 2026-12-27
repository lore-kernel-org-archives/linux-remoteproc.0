Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361781;
	b=FVxLQrpnLNkuPePUgb0EYIiyX18f+hamGNnyrFf8/1JiOMKLotrxku0HfzSV68SdvuZA
	 SE+d2p1dDCVEU3BnzGsHtCODZouqesAsc4UV4mezb7jFgg6PDK9xw+jFPCVtNGDZq5plo
	 rlHk1/x8Y7+ucaNl0XZznho2A4DPaIlLPVufa/j2/IQZZiahO7AKBf7wEnyuYcCiauIOB
	 xbCIvPN5m3R/+hIhcZPqCv+sNsXlK23N5mkk4Q7SIuRUjcXNxYatrVgnx+O0vrCvVlwIa
	 3X0CaZeXwItiE+74znDya5k3MookZYdj75HC3xzgvrdrHD1oW7sYDLMAVvbSl/ampBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361781;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yRpY9AyhRlQEkWieOxtInx4DJPUNLImRdm8JebqvEik=;
	b=JVhi0TS/fT9zjL7UA9ywV3kskuLqRcB2Rvjr6u3HVIdOQKU0/SnThirVy69OSY2jE+gZ
	 Xtjx/RA8B2zvW92bWZQUhANujpGCC1qQ0j4n58kXyxulxBEIDpYFKEIJn3Cw05V7Yfifp
	 xWIZ/90W7+0RHJ5stJbMxDIgY7FuTlLBqfvGiW8c59qrmDWV58IC8xfbvNjMqqDWkZOOP
	 J3PWCc3VoHhxP3JiD4CyZJyp+ca0z3GrJG3LWN97+kDCvzqxs3/o0PZN6K905gRg5oi5o
	 sY2o7L7N64hiNZRy0AoACPOaJTOlGOuBZ7ZVewuTmifpVkH1y+1qla1Hmm/vAJDS2Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ifctnkdu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D97606A31F;
	Sun, 27 Dec 2026 08:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ifctnkdu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B63711F000DA;
	Sun, 27 Dec 2026 08:56:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798361781;
	bh=yRpY9AyhRlQEkWieOxtInx4DJPUNLImRdm8JebqvEik=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ifctnkdu8Wu59YsDA1b8rUsWi9pnSvHTLWlTwRI7ZSfkJAnk1cSvid5Gfev/nqizJ
	 jg6PuVwR9OctX+iExjM6ZrlFza0rGzO8NgW2VcDEroeKZH6tAZ1m9yx7qkF9+cTqUX
	 8XhTXaIPWwvThvI7DUdLjoyvZCVInMGbSNjMYgrIFc+LiuApkQ5RBYNnNk+RGfSX77
	 u4Sm9bZ/6gbDKqFkBNcJ8MBd1+XHuuA/zYr4VmmAf0Qx6+HzHBVhWFU9xyR5LccyYu
	 jvHK50Hs1dxEi8veO/wm0J5jS6E+bdS0yyeugEr87PnXyh15v+yiaHEMwXsMDgcAzj
	 0K/13FBsuGtzw==
Message-ID: <sashiko-outbox-289497@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] arm64: dts: qcom: sdm845-db845c: Feed the IMU CLKIN
 from GP1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261227-sdm845-imu-clk-v1-4-13d6b5290782@oss.qualcomm.com>
References: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
 <20261227-sdm845-imu-clk-v1-4-13d6b5290782@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 08:56:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: GP1 32764 Hz rate triggers
  convert_to_reg_val() underflow
--

commit d1d7ce9052f08f2afac9f0df0e219b5853659964
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

arm64: dts: qcom: sdm845-db845c: Feed the IMU CLKIN from GP1

This commit adds an imu subnode under slpi_pas on sdm845-db845c to feed
the 32 kHz sleep clock through GCC_GP1_CLK on GPIO78, and disables that
subnode in the navigation mezzanine overlay.

> diff --git a/arch/arm64/boot/dts/qcom/sdm845-db845c.dts b/arch/arm64/boot=
/dts/qcom/sdm845-db845c.dts
> index 02cb29afb2469..79c9abc1b691a 100644
> --- a/arch/arm64/boot/dts/qcom/sdm845-db845c.dts
> +++ b/arch/arm64/boot/dts/qcom/sdm845-db845c.dts
> @@ -806,6 +806,17 @@ &slpi_pas {
>  	firmware-name =3D "qcom/sdm845/Thundercomm/db845c/slpi.mbn";
> =20
>  	status =3D "okay";
> +
> +	imu {
> +		clocks =3D <&gcc GCC_GP1_CLK>;
> +		assigned-clocks =3D <&gcc GCC_GP1_CLK_SRC>;
> +		assigned-clock-parents =3D <&sleep_clk>;
> +		assigned-clock-rates =3D <32764>;
> +
> +		pinctrl-0 =3D <&imu_clkin_default>;
> +		pinctrl-1 =3D <&imu_clkin_sleep>;
> +		pinctrl-names =3D "default", "sleep";
> +	};
>  };

[Severity: High]
Does assigning 32764 Hz to GCC_GP1_CLK_SRC misconfigure the clock to
~255 Hz instead of 32764 Hz?

gcc_gp1_clk_src uses clk_rcg2_gp_ops, and sleep_clk runs at 32764 Hz.
When of_clk_set_defaults() calls clk_set_rate(gcc_gp1_clk_src, 32764),
clk_rcg2_determine_gp_rate() runs clk_rcg2_calc_mnd(), which sets
u8 f->pre_div to 0 for pre_div =3D=3D 1, and then underflows it to 255:

drivers/clk/qcom/clk-rcg2.c:convert_to_reg_val() {
	f->pre_div *=3D 2;
	f->pre_div -=3D 1;
}

calc_rate() then returns 255 Hz, so clk_core_set_rate_nolock() does not
bail early and reprograms gcc_gp1_clk_src to ~255 Hz.

Beyond leaving the IMU clock ~128x too slow, enabling gcc_gp1_clk
(BRANCH_HALT) in qcom_pas_start() polls clk_branch_wait() for only
500 us against a ~3.9 ms period, which can time out with -EBUSY and
break SLPI startup.

Also, if clk_rcg2_set_gp_rate() hits pre_div =3D=3D 1 directly,
__clk_rcg2_configure_mnd() writes the unmasked 0xff into *_cfg with |=3D,
corrupting bits 7:5 of CFG_RCGR.  Handling f->pre_div =3D=3D 0 in
convert_to_reg_val() and masking f->pre_div before writing *_cfg would
avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-sdm845-imu=
-clk-v1-0-13d6b5290782@oss.qualcomm.com?part=3D4
