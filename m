Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145126;
	b=1wdcTAxjEagukMjn9bSPLHU5TuTItJ0+6nXLPl2NiBnUlxaCeVWlIP+KtA3+x7Tylbro
	 pZRiSGsMspNdbbznLYiZyi0AMNRb6qxW4ZRs7WOaYYw5EAz8DMLPR0dWcMTIy/FeBARAI
	 ZtP5AcHlVbeUMfIP5hadKa9DZSGHGYIQzwN0zY3HN7gIKTy/mN4LCyHksxaqPqNQGY2bd
	 DO7IJ+dPSBvh2k4DT/WVyzkxS5jEMeGBKLtVBj7WmcOzueB293cdXPoYklYlB0K9mW8wf
	 wnxOCSm0LCW/dD79iCnNknVryQzU7EmBvSJbDhio30d4hYHmFrms9PmZ7I7yz+HMw2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145126;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DmB3zVBlAeYDrrnRsm55W7E7Twi8WiI4k/d5kvU07Rc=;
	b=i2TJ/5heT0Ndh4hv+tyBlgmHfiMjDYw1zsMy8lRZf7m9hAZoweth1N0sJjfVDRKAuXsp
	 MSBQNSxGvJbRys2Hf3jT5nIwXspM+eAaAa40UITsIut5VQTaJ62p61oAEWsKnpyd+yLUg
	 sSxzqBE/NRCV1ceLUlAzZlbyiR2Ep/xXU5599BeiwheRl2akoi0M3Vq9mGy/29Fkri8s4
	 OdReroayribnFelwbo1rSlXf5mRY6dGzLxgnC7l03yGUQwiwNbL/NJqdTp918FAxRLnwN
	 culK9dgEa5afZNMjUMhY8m0oyq5PEL6whopSKBQlUagcVpyFSl5NwAPp/3W/6jDfVxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6LDnhzb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED09606A322;
	Thu, 24 Dec 2026 20:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6LDnhzb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D0EA1F000D9;
	Thu, 24 Dec 2026 20:45:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798145126;
	bh=DmB3zVBlAeYDrrnRsm55W7E7Twi8WiI4k/d5kvU07Rc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P6LDnhzb2HKk2g2PMpBWw01/BBKmBLDJu5ctANjbNwj6xSfeaJ1flda7XlD2nsaCh
	 D4mD+5HWILgzwh3EOLGEL+IFHC1pIhg9wWnVtre++Z/fOX3neWf90+2GHLqLCI5N6w
	 LRWtqX9i9qiGZ09e9l62G7iAzi0h680xeaTRwqCtKmuO6BYrCOrPRCOfUuxycZYKd6
	 CI9D/1H0FGJ27lYvdzWYFLohdKYKIt2Ayv47q4+D3h7V1Jf4xDWSL2/3Ubybt5q8HM
	 hnznOKj+8q3JrZKTwGDp3fTHgO0kwEFS7TFImyV+7lqfGbgRN59kabC6SGjS47pLEG
	 38jwJF1Qm56iw==
Message-ID: <sashiko-outbox-287678@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] firmware: qcom: scm: add
 qcom_scm_is_pas_get_rsc_table_available
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chia-I Wu" <olvaffe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org
In-Reply-To: <20261224-mica-adsp-v1-1-798e8b7f7390@gmail.com>
References: <20261224-mica-adsp-v1-0-798e8b7f7390@gmail.com>
 <20261224-mica-adsp-v1-1-798e8b7f7390@gmail.com>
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
Date: Thu, 24 Dec 2026 20:45:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] firmware: qcom: scm: new PAS availability helper bypasses
  qcom_pas
--

commit 9e3cce611c3e9dfd81c706375133adbf2ecd8538
Author: Chia-I Wu <olvaffe@gmail.com>

firmware: qcom: scm: add qcom_scm_is_pas_get_rsc_table_available

This commit exports qcom_scm_is_pas_get_rsc_table_available() to query
whether the QCOM_SCM_PIL_PAS_GET_RSCTABLE SCM call is available.

> diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qco=
m_scm.c
> index ee2d801892b0c..1da2bc5544243 100644
> --- a/drivers/firmware/qcom/qcom_scm.c
> +++ b/drivers/firmware/qcom/qcom_scm.c
> @@ -1038,6 +1038,19 @@ static bool qcom_scm_is_pas_available(void)
>  	return true;
>  }
> =20
> +/**
> + * qcom_scm_is_pas_get_rsc_table_available() - Check if PAS resource tab=
le
> + *					       retrieval is available via SCM
> + *
> + * Return: true if QCOM_SCM_PIL_PAS_GET_RSCTABLE is available, otherwise=
 false.
> + */
> +bool qcom_scm_is_pas_get_rsc_table_available(void)
> +{
> +	return __qcom_scm_is_call_available(__scm->dev, QCOM_SCM_SVC_PIL,
> +					    QCOM_SCM_PIL_PAS_GET_RSCTABLE);
> +}
> +EXPORT_SYMBOL_GPL(qcom_scm_is_pas_get_rsc_table_available);

[Severity: Low]
Should this availability check be exposed through the generic qcom_pas
layer instead of exporting qcom_scm_is_pas_get_rsc_table_available()
directly from qcom_scm?

Other PAS client APIs, including qcom_pas_get_rsc_table(), live in
drivers/firmware/qcom/qcom_pas.c and dispatch through struct qcom_pas_ops
to either the SCM or OP-TEE backend.

Because qcom_pas_ops_tee implements get_rsc_table via OP-TEE rather than
SCM, querying QCOM_SCM_PIL_PAS_GET_RSCTABLE directly returns false on
TEE-PAS platforms even when resource table retrieval is supported.  That
would cause callers to fall back to IOMMU_DOMAIN_IDENTITY unnecessarily.

Exposing a qcom_pas helper in include/linux/firmware/qcom/qcom_pas.h
backed by struct qcom_pas_ops would keep callers backend-agnostic.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-mica-adsp-=
v1-0-798e8b7f7390@gmail.com?part=3D1
