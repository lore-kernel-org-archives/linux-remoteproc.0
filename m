Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798319117;
	b=Fm5fn3svq3H6TqeXcEj+fzhQq/lgxlLY7anfNwOQej5A9gX04KpG6bb/ND5OaZ8euk7Z
	 V/LoNsbtkrd05/hX7yd9vWnVQ9AGL3GZhVGq3z7p+fZ3S+rrIQrw7S8SjWItSgnlhqvY8
	 QwBcxt8IGIMHPd62HiEW9cDGE14uzl2f8Zm1THP3sVwJ4oUDef4bdoLWeTXnqIt/gDpFl
	 PA2BCo9c27iKGMqB8ogYHOmStbzH0bhNQq4UbYrRCMZQfmmzW2Eg6dUBAAoPWKvkeVNiy
	 Er0hgj/EmbhJC5P2okXDJluAIU990cOb89w6HNyEzkOxtddnkHPWZBvT3k0ha4sLCfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798319117;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pn5EKiDAYrIIzcHhKmTvC7x32FNolqyfDQ4HGFux13I=;
	b=t3SSJglbKkMqiSBZI1D4s1qnAEMwR7p7TuzvVqaO70HJi9geqfCzFJtabfIxNtrvDnpF
	 N8s0dyqGcZLuSamaIUIDyxZ4xiWHLwTsJ+q72coXC1UgbICsRBxRbWCMoRKU/aaZoog+y
	 bY92kwaDP1JFo7va7/uH1qkMIdf0wCnYyAXl3CocRrRkj3AN5Y1++xvT6Al8naX4ETlRM
	 YMxd8IInhAGChNiJ3NBok38yllMo7F/LTbpkzF8ZOmiei+EDl3vMVRM1wM2+jHb1hdZTR
	 gZDpbglnhHsm+ZUtO3xy3kmFUvdj+7eh5z9hzBaFyc2rSIPaxlp5j+6xzF5lC4rNWpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWcaPLtN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7AD9606A31A;
	Sat, 26 Dec 2026 21:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWcaPLtN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46E5B1F000D9;
	Sat, 26 Dec 2026 21:05:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798319117;
	bh=pn5EKiDAYrIIzcHhKmTvC7x32FNolqyfDQ4HGFux13I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mWcaPLtNwrNF1Z0vCVtWUNdYKKVeaFQ+yBdqwyPuP0gO2iMtPgerouNsp0hNj4IuL
	 8S6R/sgwQvEEB8lP7oWRNB9mqT4q4OzjRfQCswLktKaoByep3KEO/4H8jFs9/FN1lq
	 FUUvi8UvNr3yuzi/wx39SBxq2l3Fg+DvrQXgdFLRWfmC4CO+O9+c6Q1FWOaF1+GPEA
	 bQ3BtBxYBT+7Qeebkc4mIeZ9RCK9qlqDWW259IOYeOsXdqHLapb7LLRoWpP4Vk79bs
	 cXW1iOlC6JE+aYJYq780pjGRSvoy882nVymEc+l1kymBL6g8upWlC4q0PXQmTdIVcy
	 mrjIIL8cabN+Q==
Message-ID: <sashiko-outbox-289246@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] remoteproc: qcom: Report a running remoteproc to new
 SSR notifiers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladlen Grachev" <webholt@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org
In-Reply-To: <20261226-op3t-ssr-replay-v1-1-7e0496107225@gmail.com>
References: <20261226-op3t-ssr-replay-v1-1-7e0496107225@gmail.com>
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
Date: Sat, 26 Dec 2026 21:05:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] remoteproc: qcom: SSR replay causes double enable in
  qcom-ngd-ctrl with PDR
- [Low] remoteproc: qcom: info->running stays true when crashed with
  recovery_disabled
--

commit c8829f02840d4de757cee84b3635858bac2d41f4
Author: Vladlen Grachev <webholt@gmail.com>

remoteproc: qcom: Report a running remoteproc to new SSR notifiers

This commit tracks whether each Qualcomm SSR subsystem is currently running
and synchronously sends QCOM_SSR_AFTER_POWERUP to newly registered notifiers
if the remoteproc is already up.

Link: https://lore.kernel.org/all/20220510144219.806391-2-y.oudjana@protonm=
ail.com/

> diff --git a/drivers/remoteproc/qcom_common.c b/drivers/remoteproc/qcom_c=
ommon.c
> index 5294e327f1587..552df1d458de8 100644
> --- a/drivers/remoteproc/qcom_common.c
> +++ b/drivers/remoteproc/qcom_common.c

[ ... ]

> @@ -425,8 +429,23 @@ void *qcom_register_ssr_notifier(const char *name, s=
truct notifier_block *nb)
>  	if (IS_ERR(info))
>  		return info;
> =20
> +	mutex_lock(&info->lock);
>  	srcu_notifier_chain_register(&info->notifier_list, nb);
> =20
> +	/*
> +	 * If the remoteproc is already running, the notifier has missed the
> +	 * QCOM_SSR_AFTER_POWERUP event: report it now.
> +	 */
> +	if (info->running) {
> +		struct qcom_ssr_notify_data data =3D {
> +			.name =3D info->name,
> +			.crashed =3D false,
> +		};
> +
> +		nb->notifier_call(nb, QCOM_SSR_AFTER_POWERUP, &data);
> +	}
> +	mutex_unlock(&info->lock);
> +
>  	return &info->notifier_list;
>  }
>  EXPORT_SYMBOL_GPL(qcom_register_ssr_notifier);

[Severity: High]
Can replaying QCOM_SSR_AFTER_POWERUP here cause qcom-ngd-ctrl to enable the
SLIMbus controller twice on PDR-enabled platforms?

On SoCs such as SDM845, qcom_slim_ngd_ctrl_probe() registers both a PDR
lookup and an SSR notifier for lpass. If the ADSP is already running at
probe time, this replay fires QCOM_SSR_AFTER_POWERUP synchronously and
pdr_notifier_work() later delivers SERVREG_SERVICE_STATE_UP.

qcom_slim_ngd_ssr_pdr_notify() schedules ctrl->ngd_up_work on both events
without checking whether the controller is already enabled. A second
qcom_slim_ngd_enable() call leaks the first QMI handle, underflows runtime
PM, and re-initializes active slim_controller locks and IDRs.

[ ... ]

> @@ -481,8 +503,11 @@ static void ssr_notify_stop(struct rproc_subdev *sub=
dev, bool crashed)
>  		.crashed =3D crashed,
>  	};
> =20
> +	mutex_lock(&ssr->info->lock);
> +	ssr->info->running =3D false;
>  	srcu_notifier_call_chain(&ssr->info->notifier_list,
>  				 QCOM_SSR_BEFORE_SHUTDOWN, &data);
> +	mutex_unlock(&ssr->info->lock);
>  }
> =20
>  static void ssr_notify_unprepare(struct rproc_subdev *subdev)

[Severity: Low]
Does info->running stay true if the remoteproc crashes with
rproc->recovery_disabled set?

When recovery is disabled, rproc_crash_handler_work() sets rproc->state to
RPROC_CRASHED without calling rproc_trigger_recovery(), so ssr_notify_stop()
never runs.

Any driver calling qcom_register_ssr_notifier() in that state then receives
a spurious QCOM_SSR_AFTER_POWERUP event with crashed =3D false, causing
qcom-ngd-ctrl to attempt bringing up SLIMbus against a crashed ADSP.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-op3t-ssr-r=
eplay-v1-1-7e0496107225@gmail.com?part=3D1
