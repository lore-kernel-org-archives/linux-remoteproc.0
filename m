Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798508597;
	b=1Ss2brpXPOWPG7e6ZZ+RYz2oYq6cbWTgQTIryyWifIIXkrqhn9xzc+1y37MMqhIToo3j
	 zgOMYFglv6IgvZUjReNEraEQksdgT0fVWWhqO43eHBiL4IcVx9ewcqlTtWLwGK1QjM3zl
	 N2pv4G6NJf1JUMKlDZFKZtBtsF6SuqU1O7ZkVflQ9bV8LgKhGVZ/Pr51wELPmjVmeekB5
	 hi8ntzpZHIt2Lh18CsKgqx+er6FJqEZcD7Wnw95NzwwmVJR/mI+gln9g4FZHgnJcLq0sq
	 ZSKrKwILfZj2Pkkl+tVDTq+43ilT8kA3/MRcb8MhSarh998vOkow+/g4F7UTnRnNjqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798508597;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BdCmvFXmJUg7Oa3ylkqr2jqFaDTs7073bbfYCJYfoyA=;
	b=y9FEgd9vKyI0HqYyCHIfgtgcl6YaMop8Sl+6753jp3sfqcnsf1ryvbihNNTMgoKVFNUM
	 n30noDh8ionUgc5bAtc+mA2rEMLMHeTRdxdPfbsCQbpgfnH29VeR1JuotQ+5q84MW9hZf
	 KEx1pxYRiGvnsQXPY1A5BScfkMuX6vMN6OHqvRxariARz9xozR3d4WOzS1MsSb9kBty0j
	 3XIs5T/2VWYovnO4wJ0b3qShyJwPLMTj6dfODAzrXDpPC50/CJIdogEuJEZ3z+xawaDIz
	 awGGXuyLyqXsG8fOk7SfgVo2kmXcVjOW9HH7JkreATV9+ygmhStFHUcQnWkabmTDW+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M4wyt6gj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D9D3606A31F;
	Tue, 29 Dec 2026 01:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M4wyt6gj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAC3C1F000D9;
	Tue, 29 Dec 2026 01:43:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798508597;
	bh=BdCmvFXmJUg7Oa3ylkqr2jqFaDTs7073bbfYCJYfoyA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M4wyt6gjKd6/JFq/s4eUKvq+4XdB/VjB9554SKowZInZvTYNYXcZlrMNdT/YdVMm7
	 cKyIMwUOJHTQQtwQgNxiCxpgrqjdwMaiBd+1Z+6k6n8l0wEjOfAyOpmpKNflI545fC
	 yBNPfosRtpSABjNtzEkghlKqytu1j/+oEg6zwB1yqpcCHQvE0e+pDEcsNGzF5kcwzl
	 0KoH0fcAYK6W7EX4szAXRMQT4yCnzK+C6VEbW9ySz2Xm55B3/Gs/Qi6qs6aZ3kLh/J
	 vBG0+L5tO8xajZEKmoKjWlyXi02FLv+qW0wfiJ0/Exh9arJnzSh+BT+OxE379HxrCg
	 AzgAePhFoJsoQ==
Message-ID: <sashiko-outbox-291044@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/5] remoteproc: qcom_q6v5_pas: fail early without
 get_rsc_table
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chia-I Wu" <olvaffe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-remoteproc@vger.kernel.org
In-Reply-To: <20261228-mica-adsp-v2-4-4605bb83dce9@gmail.com>
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
 <20261228-mica-adsp-v2-4-4605bb83dce9@gmail.com>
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
Date: Tue, 29 Dec 2026 01:43:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] firmware: qcom: racy ops_ptr load and probe TOCTOU for
  get_rsc_table
--

commit e246c35229d9269615e4c1e919b395168c8665a2
Author: Chia-I Wu <olvaffe@gmail.com>

remoteproc: qcom_q6v5_pas: fail early without get_rsc_table

This commit checks qcom_pas_is_get_rsc_table_available() during
qcom_pas_probe() when rproc->has_iommu is set, returning -EOPNOTSUPP
early if unavailable, and caches the use_tzmem flag in a local variable.

> diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom=
_q6v5_pas.c
> index ff2483529d739..50c454ba466f5 100644
> --- a/drivers/remoteproc/qcom_q6v5_pas.c
> +++ b/drivers/remoteproc/qcom_q6v5_pas.c

[ ... ]

> @@ -948,6 +949,17 @@ static int qcom_pas_probe(struct platform_device *pd=
ev)
>  	}
> =20
>  	rproc->has_iommu =3D of_property_present(pdev->dev.of_node, "iommus");
> +	use_tzmem =3D desc->needs_tzmem;
> +
> +	if (rproc->has_iommu) {
> +		if (!qcom_pas_is_get_rsc_table_available()) {
> +			dev_err(&pdev->dev, "PAS get_rsc_table required\n");
> +			return -EOPNOTSUPP;
> +		}
> +
> +		use_tzmem =3D true;
> +	}

[Severity: Medium]
Can this call to qcom_pas_is_get_rsc_table_available() race with
qcom_pas_ops_unregister() and dereference a NULL ops_ptr or fail probe
with the wrong error?

drivers/firmware/qcom/qcom_pas.c:qcom_pas_is_get_rsc_table_available() {
	return ops_ptr && ops_ptr->get_rsc_table;
}

Unlike qcom_pas_is_available(), this helper reads ops_ptr twice with
plain loads instead of loading it once via smp_load_acquire(&ops_ptr):

CPU0                                    CPU1
qcom_pas_probe()
  qcom_pas_is_available()
  ...
  qcom_pas_is_get_rsc_table_available()
    ops_ptr !=3D NULL
                                        qcom_pas_tee_remove()
                                          qcom_pas_ops_unregister()
                                            smp_store_release(&ops_ptr, NUL=
L)
    ops_ptr->get_rsc_table              <-- NULL pointer dereference

If the compiler reloads ops_ptr across a concurrent unbind or unload of
qcom_pas_tee, ops_ptr->get_rsc_table dereferences NULL, and the plain
load is a data race against smp_store_release(&ops_ptr, ...).

The missing smp_load_acquire(&ops_ptr) also leaves ops_ptr->get_rsc_table
unpaired with smp_store_release() in qcom_pas_ops_register(), which runs
right after qcom_scm_probe() assigns qcom_pas_ops_scm.get_rsc_table.

Finally, if qcom_pas_ops_unregister() completes between
qcom_pas_is_available() and qcom_pas_is_get_rsc_table_available(), the
helper returns false for a NULL ops_ptr, causing qcom_pas_probe() to fail
permanently with -EOPNOTSUPP instead of returning -EPROBE_DEFER.

Loading ops_ptr once via smp_load_acquire(&ops_ptr) into a local pointer
and distinguishing an unregistered backend (-EPROBE_DEFER) from a missing
get_rsc_table callback (-EOPNOTSUPP) would address these races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-mica-adsp-=
v2-0-4605bb83dce9@gmail.com?part=3D4
