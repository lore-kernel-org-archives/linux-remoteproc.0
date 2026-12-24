Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145127;
	b=q3c2B+gc97CyPuShLP4irqp9mjj18jVSpvjqWG2Q7UEvZPsmi4mg2/AbN6sJB6w7XQ5L
	 TTX4CyPzSVOIoTzf+oON1/jV6xAhqNmq1AvqnEClLAv7yVdIwqD1TNGihVexvuxCzX46y
	 V2h4boubIG7EMKPNXGXRwtLV+W+GRyQEOlYsJKSCyQ3MKFg3kugtjwfTfD1waXEDJT5Ou
	 A8yt5E2u9THk/zTHWheZA2fuk/1jPxLLRUyf2rv4lQfFzcJ0K+u8SUl9S/+p+Obv44msT
	 OCaGF0dVW20dxHJ8hEpJTm481ibkLnIwN6eS0/2ajeB00x4c8Srq1PxFmnS/DWkgIiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145127;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8/QawoeTiHfKMgaZ/SVEQJBn3AFzvfgOmwl8DHjnKG0=;
	b=RUlvhcMPMZ0tHeS0Tlm4qRKz4fcdLI73ZdtLfTvBNgBKeQvoMNfxwO7jXd3WwrtJnepg
	 /NHpduFKajdY8pZywsyY9AuEjP+N893kCAXfLpfr2DWfiv0SRyoHfDYt4A47ZC+xQ8KQi
	 /gwQGCmC2/9r0RaFj74tm4A1jvdqRQYuAg0quToOeuNzjnzlWaVbKVGUTJcTpx3/JYaZP
	 0/h/CzPUbSAbZN4DmbCOTqHZvpqfCNdg105GSRUk52e0/OJQTxlMz7QxLODJOMrPTLKEe
	 F2uF7YZ8hELHHIjpInRybs80jwpqn/iC+gBmRegPuc/BsS3pPUS472yDa74itB23Bcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FjQmnZI9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63400606A32A;
	Thu, 24 Dec 2026 20:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FjQmnZI9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE0B41F000DA;
	Thu, 24 Dec 2026 20:45:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798145127;
	bh=8/QawoeTiHfKMgaZ/SVEQJBn3AFzvfgOmwl8DHjnKG0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FjQmnZI99HUKERzrftolULFVb9lnCmfFD+Nd/07VAifj0+GlzMR5udk/R6cWbCiWl
	 e/581r6UiTYIJeIF0Tps9CPWhRKKJLCis3OWDTLP7/hoYpVHUo0mfD9iih/QagmEYA
	 O6tw0/mRlopAuMp8vyMrBDzLCXUEbFMAQrf0V8gI/HXytvNLXB0omSRZSUe581bEsa
	 hP8R+eN6KhUtP5i+u2tQr5bAqd5AzETAShTus7CtQ8MBjsMYQP0+UjniQXQhgrDQeM
	 QMXVAzUNFUREoY9P4qEVC/eXmFXkvpWOB4sEnCSu5QUs6ebsJVyG1L4UMZJKXlTvdE
	 dCvdKYzQQS8OQ==
Message-ID: <sashiko-outbox-287679@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] remoteproc: qcom_q6v5_pas: decouple has_iommu and
 use_tzmem
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chia-I Wu" <olvaffe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org
In-Reply-To: <20261224-mica-adsp-v1-3-798e8b7f7390@gmail.com>
References: <20261224-mica-adsp-v1-0-798e8b7f7390@gmail.com>
 <20261224-mica-adsp-v1-3-798e8b7f7390@gmail.com>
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
Date: Thu, 24 Dec 2026 20:45:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] remoteproc: qcom_pas_probe() clears has_iommu under global
  IOMMU passthrough
--

commit 6f23b40746d03d1c8dc153c62cf172647805de9a
Author: Chia-I Wu <olvaffe@gmail.com>

remoteproc: qcom_q6v5_pas: decouple has_iommu and use_tzmem

This commit separates use_tzmem from rproc->has_iommu in qcom_pas_probe()
and clears rproc->has_iommu when the device's current IOMMU domain is
IOMMU_DOMAIN_IDENTITY.

> diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom=
_q6v5_pas.c
> index ff2483529d739..eda35ee2ed6dd 100644
> --- a/drivers/remoteproc/qcom_q6v5_pas.c
> +++ b/drivers/remoteproc/qcom_q6v5_pas.c

[ ... ]

> @@ -948,6 +949,18 @@ static int qcom_pas_probe(struct platform_device *pd=
ev)
>  	}
> =20
>  	rproc->has_iommu =3D of_property_present(pdev->dev.of_node, "iommus");
> +	use_tzmem =3D desc->needs_tzmem;
> +
> +	if (rproc->has_iommu) {
> +		const struct iommu_domain *domain =3D
> +			iommu_get_domain_for_dev(&pdev->dev);
> +
> +		if (domain && domain->type =3D=3D IOMMU_DOMAIN_IDENTITY)
> +			rproc->has_iommu =3D false;
> +
> +		use_tzmem =3D true;
> +	}

[Severity: High]
Can this clear rproc->has_iommu unintentionally on systems booted with
iommu.passthrough=3D1?

For Qualcomm EL2 PAS remoteprocs where qcom_smmu_def_domain_type() returns
0, the IOMMU core attaches an IOMMU_DOMAIN_IDENTITY default domain before
probe when global passthrough is active.

Clearing rproc->has_iommu in that case causes qcom_pas_parse_firmware() to
return early without loading the resource tables, and rproc_enable_iommu()
to skip attaching an IOMMU_DOMAIN_UNMANAGED paging domain and fault
handler, leaving the remoteproc in SMMU bypass.

Could qcom_pas_probe() check the firmware capability directly instead of
inferring the fallback from the active default domain type?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-mica-adsp-=
v1-0-798e8b7f7390@gmail.com?part=3D3
