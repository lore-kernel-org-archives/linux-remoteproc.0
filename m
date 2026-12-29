Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798508720;
	b=Sa9WBjc3EXtATMRiVTyMCYx3KcGf9dZrR8P9IsEbliFafSEn7Gifs4J4R45D/6VVbbAR
	 4ELt4R6Aiq/mCHeHqBqVUzAoWu7ucfUabirj/Zsi7XZ0KTORWdE4lnzPRkzG0tV2Nysmt
	 y9G3pLyNfeJxNKmR1jA1F2p5VQqSx0tR8axMiaedHmtSlv8RtxLDSc2lzHUKJWpb3IJu1
	 pFbUPXKvm4Uuv+jwdPXBrWHlDSCl/4KtVU3piXiiwg3kTX6V163yMBQEnumCNZQrWP1i7
	 QSFJeCyMaxA6ZUNKzcOi5BkzKdwSD7VAl5oFo5BTHPn0yIs2n8F/ZrUvFILXG6wGU3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798508720;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y96Oc8vmWUXooag1Bs3v/LzEGeoKM6HRBMEJunvSnrA=;
	b=qvYEjAaN5iUeJN2/Bm+ehnewuqbHdkT3kJ63uPoQDU3wIqUKorKdQq3NLa+bEbunl/f7
	 NQs+b/sD5sT9Z4FpIEWfn75j++UvJeUu4eRtKvTR2axuCnjTNzXuURh1E+6BOHMjMNkEZ
	 JfXxNiBoM4l4srPIWH/vhXPNguzNQ+9k73WpzpS2dvr/l0l8BP4Bwzy35IdjA4mBPTpmr
	 tuXNpoGMQ2UvyYCRMtWxSkp4ScJR4Mh2aIsl3BT8zj9RoeMUeq0q7Wrkw33IPSKNJhaQi
	 icdUZTo42mrFqtPVfiMkI0YrYvRgCzglEu5qE1frpnnpfhn2Moy998JyEwfpqvnhxhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UutRIgfT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F26606A31F;
	Tue, 29 Dec 2026 01:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UutRIgfT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42A621F000DA;
	Tue, 29 Dec 2026 01:45:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798508720;
	bh=y96Oc8vmWUXooag1Bs3v/LzEGeoKM6HRBMEJunvSnrA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UutRIgfTsWVODCIb8OS0fesf7B3JkrC7grgom3g3A5fcE1rwIcMZA+FaEsR/F7pgI
	 onevRYdOccc3ESDbKnRFOtD3wJBW/89K8KmM+thbelJfIt6uWXz6YS/52svkAMsIOJ
	 IfC9iVlhHSqGQGrPNcwFBLRN2AlGsq5ZkI6XxynJHGFQ7gEAGsuOSfYGIJPN8kzXd5
	 HvCUsO58MsO8vy4J5xRcePNnwBvMTgplfBiVKWNPcCD3HS8J8oYAUGpgHfA+sssMPN
	 5S4kkI42xFznH5OOT/nbsQcQbFoLD5rw2FAz4kmB1gtsHZpeixIIHnc1QqKrX8NX26
	 ZN5P0uJMTU4ZA==
Message-ID: <sashiko-outbox-291045@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/5] firmware: qcom: make PAS get_rsc_table optional
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chia-I Wu" <olvaffe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-remoteproc@vger.kernel.org
In-Reply-To: <20261228-mica-adsp-v2-1-4605bb83dce9@gmail.com>
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
 <20261228-mica-adsp-v2-1-4605bb83dce9@gmail.com>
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
Date: Tue, 29 Dec 2026 01:45:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] firmware: qcom: racy ops_ptr load in
  qcom_pas_is_get_rsc_table_available()
--

commit ea75a01f58d9886e117a0f3071c9b0f9be8cb6e9
Author: Chia-I Wu <olvaffe@gmail.com>

firmware: qcom: make PAS get_rsc_table optional

This commit makes qcom_pas_ops.get_rsc_table optional, adds
qcom_pas_is_get_rsc_table_available() to query whether the active PAS
backend provides it, and exports qcom_scm_is_pas_get_rsc_table_available()
for arm-smmu-qcom.

> diff --git a/drivers/firmware/qcom/qcom_pas.c b/drivers/firmware/qcom/qco=
m_pas.c
> index 7fb3eae7cedd6..ebf3df9821e72 100644
> --- a/drivers/firmware/qcom/qcom_pas.c
> +++ b/drivers/firmware/qcom/qcom_pas.c

[ ... ]

> @@ -327,6 +329,19 @@ bool qcom_pas_is_available(void)
>  }
>  EXPORT_SYMBOL_GPL(qcom_pas_is_available);
> =20
> +/**
> + * qcom_pas_is_get_rsc_table_available() - Check if PAS resource table
> + *					   retrieval is available
> + *
> + * Return: true if qcom_pas_get_rsc_table() is supported by the active P=
AS
> + * backend, otherwise false.
> + */
> +bool qcom_pas_is_get_rsc_table_available(void)
> +{
> +	return ops_ptr && ops_ptr->get_rsc_table;
> +}
> +EXPORT_SYMBOL_GPL(qcom_pas_is_get_rsc_table_available);

[Severity: Medium]
Can the unmarked loads of ops_ptr race with qcom_pas_ops_unregister() and
cause a NULL pointer dereference?

qcom_pas_tee_remove() calls qcom_pas_ops_unregister() on unbind or module
unload, which clears ops_ptr with smp_store_release(&ops_ptr, NULL).
Without snapshotting ops_ptr into a local variable, the compiler can load
ops_ptr for the non-NULL check and reload it as NULL when dereferencing
ops_ptr->get_rsc_table:

CPU0                                CPU1
qcom_pas_is_get_rsc_table_available()
  if (ops_ptr)  /* non-NULL */
                                    qcom_pas_tee_remove()
                                      qcom_pas_ops_unregister()
                                        smp_store_release(&ops_ptr, NULL)
  ops_ptr->get_rsc_table  <-- NULL pointer dereference

Separately, qcom_scm_probe() sets qcom_pas_ops_scm.get_rsc_table right
before qcom_pas_ops_register() publishes ops_ptr via smp_store_release(),
so a plain load also misses the pairing acquire barrier if a caller invokes
this helper without a prior qcom_pas_is_available().  Loading ops_ptr once
with smp_load_acquire(&ops_ptr) into a local pointer avoids both the data
race and the double-load dereference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-mica-adsp-=
v2-0-4605bb83dce9@gmail.com?part=3D1
