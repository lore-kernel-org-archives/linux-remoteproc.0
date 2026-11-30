Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057482;
	b=ebc+V5kgaNS1y4quIzra96S1LrWSkM/cmRicrJD5lfdVJtumWzQZ4ARJ/BM1Bt2qdQbK
	 46Dv62QXW5FOHyvPDP1VYoS6mP+dJX03HBbXfTR8Mf2XklDlS3z+y3T5Z18mGHQCzjOeN
	 LEAyVCDoFMpqzv0t+V30QG8thLekmvrzYYwpJ9OAMw9Yz2WkM1E6EUSEuz8f0YtlPsKgW
	 VSiwZtjUjupFySHrEyKyczX3450KK3A/Hk0xbn67AI+QoPF7LCtfBA1xFj7bvqlnD6qLu
	 ZEylo/ZeP79E2/6I7hQ+9GUibZ4/ETGCgX6hlfD6WXkpVbH63YuxjmwgXpS5tP/9NuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TiXSl/P4RyUKEGDllmLTTRH00i1DHsSbmfJ1se3M5Qo=;
	b=Jk4mAumgjBp7Kk96+rISQG+NiKFi/sxBagNX7JA6DnY2WnG7mjhlfmUXbDFOzbixp+tI
	 6f8Pd2sEpLZgVz5evAZeUFQjLLUteHMIrYq0nZ7S4qZ+8Qh5mzmrjxU8Xu6i87NEKrBSP
	 dYgeSMog3cVoO6MwDHrjaK8qUFr+wBCtGI8bM4LNc6RqMBM5WwVGquPKPK3z7qynT4CYh
	 TJJVSW2H9KvAv2rew63lD5cgGs5tN9+oeOG1Ao30PT5P0FYCi/dPN0lCwd3K2b93v1YCR
	 Ss8MlJLX+dQfF8mGbwj7V00nvYKHgtuhwEpEJyiRzy/Xf7HASawhjIzhcbMF3x3MrrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lbxAgWfi;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 049E9606A325
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 16:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 049E9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lbxAgWfi
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0464dd6b6so65162575ad.1
        for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 08:51:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796057481; x=1796662281; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TiXSl/P4RyUKEGDllmLTTRH00i1DHsSbmfJ1se3M5Qo=;
        b=lbxAgWfiQrW4NqyvO2oR/pmtW0esEMp2tu4TcDKvYCI++fqx4+KK2YataeUhBDzdOu
         txwPDyi3vJgqVlL9uB1JKwHPrmx3LrB8cU3EIMvQE+dcDA/jJmFjVky4uSGDSTY9+wKU
         dIUn3PZPLtRVyeDqFc2v6RHYXFeuwCe6AZWQRv7aZdcS39za2X8d1Kn+LnbwyAbh66PJ
         +Pz7W/19n51z6Nbb+78ZrOLiEuKMG8HGHNDyw0tJHoySNkjKXOnUpdDN4X78w+ayCHmr
         WLnpjBpd1dYYb9PfqSzxh8oN0M1Nw+i9HQIltbKkW1WIzPqSbXbuSDk9dyydxh48Hdor
         vy/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057481; x=1796662281;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TiXSl/P4RyUKEGDllmLTTRH00i1DHsSbmfJ1se3M5Qo=;
        b=1CaLieU4sZCJQitOcDm3ypfKhmdSy+bIePzbLUwtCxDRE0Ui+v61PC0M0v5YuSDDoW
         gcxQy4mjOq6XxuGpsCENyNdhfEtitNsVrsMpr/6YsstKWPCn4iGNlbmcQ/nCdJvk52s5
         RDDphvrjpt1ah15c2HPOs+mx43W2lJ71KNybV6gTcjIHMLXO0hYFqslqanYhHcChbLYP
         EA7H/lg1XucqsMqe2OwpgzaydtOxPh7b5lBmhb25yfspLrog7dpCniO6Rp03QSob7tsp
         Usx+rQxO7Ljp2rudY9E2RqCG6V0OsFCYet5dwF9yOq7fwrPuzfMnxVh4fBVHN7hN5lbO
         plTg==
X-Forwarded-Encrypted: i=1; AL+hErFOuDFCDZk6n9CDHbCfoP99ZI8J+8idP/1Yof3ts9FzP/y92nM5q2OPalaM3Bj0oblGHGbxZhmXJSShDvCKG1Si@vger.kernel.org
X-Gm-Message-State: APuU4Z/N4oDR80Qh+fF4OTqLiMaMrRNMjxQS25dPOPoEzPPjRDca4rtP
	lsCCBPiEZ+s17k++rRKTWjfivfQ32Gm07TnGhL6WzJXBne9BI25bMVBlrT+mQoURidM=
X-Gm-Gg: AZFdTZdMeS4m1V5Sdm/iUe+s15Cr9N5UqTJPvjEq//RgURof7IPKPLHwnJsWqaCiogO
	6HUs75x1ajruz3snhRFzaeoTAPqriF6Bh2mT4L4Cd2tCxNVj9/OKQfhrS+RJkymnoZZ0TitXvvJ
	eSegY3ihq8IYYwYZxigt1L8asiz5KTxP6C+a0plMiG6+wLa5aSAG13qPgIjurDJISrJ/351YgLY
	xsoKWV0f2oTLQbvO2E9g+pqf+Ad1mrO8jCvB9cuI3SvoQsYZ4jxxZaFQMX3Kk+M4GkRqfB9cMzq
	2juCXHHN0gVn7GPGtRTkgXwqKG+zhUxq4tGDboylGE73CRv/QE+6Y35GXdy0rvE/PBcUJQGi9Kb
	kF9ER2bsL/ymu77DvoiUSCffPolKlsF959gJ1cOF1ylXZlnI6WzTENUvd4HhwsFJnZTtZnTZdU1
	ExzR0MvjsGdI46yATlpdgZt6gc4/IPlwdQoGhviVFtjgeF0STvjEpfFLkx2uTaa3buZw1kt2cKJ
	qQ24ZHUL01ie6mOHaSDOoCIlQw0UG77BgUHuHByQQkMigyE2XU5c+RI+15zgLjjq8m8/rZZ0zQ/
	X4iVJNJRmEULzw28DbPTw1g5UyRHKgfs
X-Received: by 2002:a17:903:1c9:b0:2e9:6352:6c61 with SMTP id d9443c01a7336-2f03f15511fmr363269075ad.19.1796057481321;
        Mon, 30 Nov 2026 08:51:21 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:c67b:8f68:1819:dc4b])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee844acsm173391795ad.2.2026.11.30.08.51.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:51:20 -0800 (PST)
Date: Mon, 30 Nov 2026 10:51:18 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Francesco Valla <francesco@valla.it>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>,
	Joakim Zhang <joakim.zhang@cixtech.com>,
	linux-remoteproc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/4] remoteproc: virtio: Fixes and cleanups in the
 vdev<->pdev relationship
Message-ID: <aw2phs78Tbrq_m5L@p14s>
References: <20261127-remoteproc_pdev_decouple-v3-0-28f245622129@valla.it>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-remoteproc_pdev_decouple-v3-0-28f245622129@valla.it>

On Fri, Nov 27, 2026 at 10:48:49PM +0100, Francesco Valla wrote:
> Hello,
> 
> third revision of the series that introduces fixes and cleanups in the
> relationship between a remoteproc-provided virtio device and its backing
> platform device.
> 
> Thank you!
> 
> Regards,
> Francesco
> 
> Signed-off-by: Francesco Valla <francesco@valla.it>
> ---
> Changes in v3:
> - Added comments and expanded commit message on pdev de-registration.
> - Rebased on rproc-next.
> - Link to v2: https://patch.msgid.link/20261114-remoteproc_pdev_decouple-v2-0-95235dd056aa@valla.it
>

Applied.

Thanks,
Mathieu
 
> Changes in v2:
> - Rebased on rproc-next, solving conflicts.
> - Link to v1: https://patch.msgid.link/20261108-remoteproc_pdev_decouple-v1-0-3dc2fad4951d@valla.it
> 
> ---
> Francesco Valla (4):
>       remoteproc: virtio: Decouple vdev from the parent pdev
>       remoteproc: virtio: Rework memory release
>       remoteproc: virtio: Drop rvdevs list and associated functions
>       remoteproc: virtio: Stop de-referencing pdev from its children
> 
>  drivers/remoteproc/remoteproc_core.c     | 48 ++++++++++++++++++++-----------
>  drivers/remoteproc/remoteproc_internal.h |  4 +--
>  drivers/remoteproc/remoteproc_virtio.c   | 49 ++++++++++++++------------------
>  include/linux/remoteproc.h               | 10 ++-----
>  4 files changed, 57 insertions(+), 54 deletions(-)
> ---
> base-commit: baa1eef26d2378e403e113f3217114704e5d621e
> change-id: 20261107-remoteproc_pdev_decouple-9933eb3a5998
> 
> Best regards,
> --  
> Francesco Valla <francesco@valla.it>
> 
