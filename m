Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798362165;
	b=T7W2dqZQuqRfgkeajL9oH7iVK/jC0Ib7WLxxMTOVUPZP0x1xXGx645D3MXXDDkNp/Ea0
	 BDtzhM3Vo6jmF/oCMl5cMOepczFVBqxF/B9EquVFHlp+h9mvz1AjtazTEcWeQDL4taCYR
	 y5OdOSGtacH4mPpT8AZpud93JWcpBMqk4oB6KmlmMnUdUDOrDgACCuZ6DC7WbygI5gKFH
	 eXZ7eMIilHtrJu8FwzxCzVMUpQybRPCVoVZf6tEwRtsJXNp/+7QMe8srYdz/sGaeLLXJL
	 wKkyDazjFVmF49S7K8EXNoBZrCadn/P5nb14qjq1C8Tp/2tdym8Ipq8qD3cU72BKW7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798362165;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7D+Oh3iZ9KeAwe++uymipmo6qLMmfHaQEaKdPVDmbzo=;
	b=N64taidXDND3+qURe0nR0z+9CPuQI+Nvban5otaqwCOG+5cn61qWcsk77QvZ6hZKx9gh
	 /BG42J7sPtoHEKXeT67Psb7Esa2M6R3HSPwB0qJgjT/LtiCyTYbqNQH6mo+CFUGuvdGFa
	 FjDodDuhJGRW3i8ihAdT9nOLCTHQ+C5/P9bvp0mtAaGrwrb3Xn9kfdMRlFl3wngCLHPx6
	 5cbXblxGBFWBmunZqYVOZBXOTPc1hjn74oze7M2sI/hp/M5mKv7Dxs1gqYp0MT9prl5ia
	 +wHRTkfGMdqCMBOcVy5ll48lwhQIwpOQDO35NxETxTHxrhJGu/VB3CUv0QzkY3NlYOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTTirT8e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC151606A31A;
	Sun, 27 Dec 2026 09:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTTirT8e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1929B1F000D9;
	Sun, 27 Dec 2026 09:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798362164;
	bh=7D+Oh3iZ9KeAwe++uymipmo6qLMmfHaQEaKdPVDmbzo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WTTirT8ebiOx1RDRuOR3WXlwr6WdJEz9xhQ2kVdpORfygTilqDY0jB7pMeZJMy8HN
	 6y8RzJZuIu/wMNhUl9HVoh1aJs9EI8zM6i+OIHA29czaX6Jzg9+BK52D2GpEWE69dw
	 WdhvpfYXeEp3Y93OtQWI8PlabGLvs7AK0xE29uQJHyAMsC0hYC9CoimkFM7cz2ypG9
	 I9zXKxp+k1kxlNed3FBdlFUcPZJm+FH1EetfVQ0NiQi5f75NMWwBM7pv29bPTHMSng
	 8z3Q5dszUDVfXKVj8fX9zJlvwtTgBYbBKfANNylHdka91TdFMpyW/2QUalV28J5mmJ
	 iJZErcjeUFCQw==
Message-ID: <sashiko-outbox-289500@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] remoteproc: qcom_q6v5_pas: Enable the SLPI IMU
 clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261227-sdm845-imu-clk-v1-3-13d6b5290782@oss.qualcomm.com>
References: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
 <20261227-sdm845-imu-clk-v1-3-13d6b5290782@oss.qualcomm.com>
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
Date: Sun, 27 Dec 2026 09:02:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] remoteproc: qcom_q6v5_pas: qcom_pas_init_imu_clock() fails
  without pinctrl-0
- [Medium] remoteproc: qcom_q6v5_pas: unbalanced imu_clk disable on
  qcom_pas_stop() retry
--

commit ecc0e2b79fabd1510817bc9255da381d0f86d37b
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

remoteproc: qcom_q6v5_pas: Enable the SLPI IMU clock

This commit reads an optional IMU clock and its pin states from an imu
subnode and enables them while the remote processor is running.

> diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom=
_q6v5_pas.c
> index ff2483529d739..8c0ef7fca54d6 100644
> --- a/drivers/remoteproc/qcom_q6v5_pas.c
> +++ b/drivers/remoteproc/qcom_q6v5_pas.c

[ ... ]

> @@ -464,6 +513,8 @@ static int qcom_pas_stop(struct rproc *rproc)
>  	if (handover)
>  		qcom_pas_handover(&pas->q6v5);
> =20
> +	qcom_pas_imu_clk_disable(pas);
> +
>  	if (pas->smem_host_id)
>  		ret =3D qcom_smem_bust_hwspin_lock_by_host(pas->smem_host_id);
> =20

[Severity: Medium]
Can this cause an unbalanced clk_disable_unprepare() on pas->imu_clk if
qcom_pas_stop() fails and is retried?

If qcom_pas_shutdown() fails, qcom_pas_stop() still disables the IMU clock
and returns the error.  rproc_stop() then leaves rproc->state unchanged and
__rproc_shutdown() restores rproc->power, so a later stop attempt or
rproc_del() calls qcom_pas_stop() again.

Because qcom_pas_imu_clk_disable() does not track whether the clock is
enabled, the second call triggers clock framework underflow warnings.
Tracking the enabled state in struct qcom_pas would prevent the double
disable.

[ ... ]

> +static int qcom_pas_init_imu_clock(struct qcom_pas *pas)
> +{
> +	struct device_node *np __free(device_node) =3D
> +		of_get_available_child_by_name(pas->dev->of_node, "imu");
> +	struct pinctrl *pinctrl;
> +	int ret;
> +
> +	if (!np || !of_property_present(np, "clocks"))
> +		return 0;

[ ... ]

> +	ret =3D qcom_pas_imu_add_device(pas, np);
> +	if (ret)
> +		return dev_err_probe(pas->dev, ret,
> +				     "failed to create IMU device\n");
> +
> +	ret =3D devm_add_action_or_reset(pas->dev, qcom_pas_imu_release, pas);
> +	if (ret)
> +		return ret;
> +
> +	pinctrl =3D pinctrl_get(pas->imu);
> +	if (IS_ERR(pinctrl))
> +		return dev_err_probe(pas->dev, PTR_ERR(pinctrl),
> +				     "failed to get IMU pins\n");
> +
> +	pas->imu_pinctrl =3D pinctrl;
> +	pas->imu_pins_default =3D qcom_pas_imu_lookup_pins(pas, PINCTRL_STATE_D=
EFAULT);
> +	pas->imu_pins_sleep =3D qcom_pas_imu_lookup_pins(pas, PINCTRL_STATE_SLE=
EP);
> +
> +	return qcom_pas_imu_select_pins(pas, pas->imu_pins_sleep);
> +}

[Severity: Medium]
Will pinctrl_get() fail probe with -ENODEV when an imu subnode specifies
clocks without any pinctrl properties?

The binding in Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml
only requires clocks on the imu subnode and leaves pinctrl-0 optional.
When pinctrl-0 is absent, pinctrl_get() -> create_pinctrl() ->
pinctrl_dt_to_map() returns ERR_PTR(-ENODEV), aborting qcom_pas_probe().

Skipping pas->imu creation when pinctrl-0 is absent (or returning 0 on
-ENODEV from pinctrl_get()) would let boards without IMU pin control
probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-sdm845-imu=
-clk-v1-0-13d6b5290782@oss.qualcomm.com?part=3D3
