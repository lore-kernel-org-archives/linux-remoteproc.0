Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796305860;
	b=dTVxmoAoTKel7a0hDjw5QlM+1EkDIXbgFug2Mk3vmbTD8UJSI5RHn9gAu8sIp6Kb3aaX
	 a/GHqWI731OqhGGMP9crkzqRbdNujcoElYYbvtx08EDPaJUdeTFbm0IajNqkFdD8tVn56
	 bJtAGy/smQ8rA1/+Um1f3DepzMILnSQE0MAzM1lY4Vgoa+bojB8VnSYtrDHfSMM/qtBAO
	 UwFeOVixLkjCRcIKbS/cUfJGHiKG0wNWQFk2PXsY9xRGQ9wChtT/qbILNGeWw5Nc1RWTC
	 FHFReSUumkxaPUDAB90SmuvvNwR2HWsuiJcz4HRqCC31y92ZZenJJhAlWdB+WmEPHMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=g98yPAZxHuKwWBD8whxaQq8rdgIEwsKg2brMaxR35Ic=;
	b=jjWPSzxJJX9sw/6gtGwIgmYbl8oK+kxvmofa+SytpTOScVeGFEA8+JM4iqVJ2h5+MU4+
	 kNJAUx5tfjB9byXJGb2dn9QdhgUwQtPJMR7p48XTdzZGGiM/2ptLmwqMHsTk2R5/ZP3nl
	 6fdSj8bcMhpNhlVPLD5frtDZS6xE+Pcb9SHZsKOxadBXAMOG+yfKqIkYDpe6Sz9bKZBl4
	 e/OJmCfKuyXPij3Vtgqv8hxywq2FxO8z53ntN259h2t2HWIjJo3IgQnDRe7GBcR94a/tM
	 VW5RY9HiNuzlPMuFFMljsBIIC2VHGzLYHflFYDHC9XTFQKnXhPynMcSNAa3LR/08bLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mrWea7bJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 743D5606A337
	for <linux-remoteproc@vger.kernel.org>; Thu,  3 Dec 2026 13:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 743D5606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mrWea7bJ
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4fb5d96b3so15252357b3.1
        for <linux-remoteproc@vger.kernel.org>; Thu, 03 Dec 2026 05:51:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796305859; cv=none;
        d=google.com; s=arc-20260327;
        b=Etqx23tVHUsRrFvrlpGVQUyBNBxQAhW1lLtFsgkqawMqA7s1T5bVG5/OhuYkFu+Yl3
         1bd2VLDxKs25XXRHfITXLAQNG4yndcZVNrcxZbPsv1N1wNGx+mSvgEZ9URSCi5h6oqAP
         i8HTJ1I4UQJgw6p0wZgBg2nTcUoNk8lMtVnleJN8at/OTUHQ9qAblADkORUJe7tb1oOR
         k+M1I4AR24DO2aXj0EM9yRs+VQGpofdnN5TPMCqre/ePNUwNMo2+Xn6LnJShIrfSQlLy
         GgofW8B545DRafn6pXM8WitIex3o32p1W1hnDAGiS0piBFtEVOj4soU43e+IPgnC/imj
         TQAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=g98yPAZxHuKwWBD8whxaQq8rdgIEwsKg2brMaxR35Ic=;
        fh=JFZ5tQr7J0F9SSEnixuNBgpgkHn2f1ziwTsP0qeFHpI=;
        b=PF9sXhKUrap+96WUJGHn+KDLR1TImkLNc+MIhIp6WEJGaDYN3NBtZGwqvQjd8d77cE
         w8GmygIF+v1Tao+ULlyMJ/S5fkB95oZSlPUpkjiOs0xqRAL7x0or5iYv3ojZ8aO61IHc
         81w5TopItieCuODVSdnKdZR/Sgv3AmudcCv5N/w+xY+GhqhNejc0jVWAxFwVHxVTcMzS
         mHrppfEnmlfhmFTHUNJcgLcJroQ+NGYchcxUykOCiKpFBnbHZVAXSV+xDoX0fu2Ta1jm
         qnesqBEz7YPzRiYVygSPSkPzjqOZ8MZh7YxlcRvrvPrA5bRFT3LIXggKPggbcjz0G7hM
         SwGA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796305859; x=1796910659; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g98yPAZxHuKwWBD8whxaQq8rdgIEwsKg2brMaxR35Ic=;
        b=mrWea7bJSTjgNWQeFQSeQ+zMuK4lowbCKBGAjhuNewioUL0Pdp/iMWuOpsEPNovdRK
         Ns7Q5JJkDRt02nVSqqtTkc+LUjmgkxGCFQLIUT3McpmaHpY4L4oL6D1ljHgTrKL8NPSx
         QnelKwVRzyfOaYnVEODywr0A4INniD8HlaixUbQovRA9cZgCy4B0PCEjaqaA096+yZD8
         ceiyFYNHO8Lb1XEHrdBH3ayK8hWCDNPTZsY2e3Zi7j5zk6KLTly2qoH6U8m0tSUFuN/d
         /8kmeTaZ557wgtKh7uMLBx9uo4VVIII/RfWNFyDoA0Lfv0Zm2gHQc1jGtZ1VpykMNT5U
         U0/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305859; x=1796910659;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g98yPAZxHuKwWBD8whxaQq8rdgIEwsKg2brMaxR35Ic=;
        b=IRv+xVzPQ4OyVsnLfuBQ9crQ7OsgJ3LRkXpMg5LmrO4MNf+QM+JOkaamNErIK8v9Gq
         gMfesasqoFqJtNrrA625RufUbxYYNDSglVASifVbG+BmdqFY8LXjR6iRdX8w4TIzejmk
         zIr3g+G7H/gvbL4mYMgXlBf217oxiyAEyVhdSA5aFraCJAxhm/WhZKENgN54Tyx9bRct
         nCAl04OApwlvkKK37wyDuY+yDdUMLRluiwJcZhxwCKfzT+xVyhqJh7R95HnUxO0+EqMX
         9x1SoSsceAgK98e+zBWv277nFV0JJTXiL7stNbarYHZpmbUmpDwElExnSJsr5yX8vpGp
         qtlg==
X-Forwarded-Encrypted: i=1; AL+hErG1RIFFnihzUovcT9bQ5jhhNi28Z6whh+OmaRmfADBx1+6OJWSkYIT+zFOty9V0Reo6pRkctTYHmeLhjw3wcpGh@vger.kernel.org
X-Gm-Message-State: APuU4Z9TEeyFuh4i+KYqkT1rFMNYygphdbLvMbIoKhL26Alm5ZD1qYy0
	Xk9jQv1jdD1r2OK3kbeWVoQTszPIMd6vjT+A4UHXI1voWZeeiw560F5MEK8yOOUBI0Qk2tY7CaU
	KiTCNBGOpnpDxCwTUHXWZ70Eh2Tbft3iRKQZud68akA==
X-Gm-Gg: AZFdTZe90pMD16CIrqpHvYUbuD3iDLtzivAHIOBd+BUG3PLtRWF0l9XG9b22+So97sI
	qrfdECzyPpS1yUaoHCB0oyhah5VpJAK88lURAuFhVPVmfBXXoGbJ8eeHeGPDFRfZPfcP6BrAnU+
	+mXsXs31/8g7YKU4lCn/oozIWv+pLubBex/nEa4amV0LDcl0/CUQ6P2xHXoy69jJaX8umc5sC1a
	B07Wx7UpDGTLd5LEn6lW6j0tqRr2YJVqJy48Y6SkXRgPO5U9JFNrYGoFYeetQ8O7/3WmK/HqiV1
	QKTvklJ/QfMoDKMUnjSZ+45gRwLT2khkntIZmrPFuv1+OLv5UY3TttSJsGn27twuVdE0A6eqkCN
	aY1MZnXl7DHNmZ4m73RjZLasDIZ8wtT+s2w6NTRvVoHnR4Hdfe3l/jZN4C7ieRA7YG4llC3w=
X-Received: by 2002:a05:690c:338b:b0:8b4:bd06:d72a with SMTP id
 00721157ae682-8b5f5965b7dmr10379217b3.7.1796305859456; Thu, 03 Dec 2026
 05:50:59 -0800 (PST)
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAFQZb6JXZPg3Ku2y5bKPFfJRD+qdR7Th5sUa01+t6FB41mYRuA@mail.gmail.com>
In-Reply-To: <CAFQZb6JXZPg3Ku2y5bKPFfJRD+qdR7Th5sUa01+t6FB41mYRuA@mail.gmail.com>
From: Mathieu Poirier <mathieu.poirier@linaro.org>
Date: Thu, 3 Dec 2026 07:50:47 -0600
X-Gm-Features: Aa3M54o5sqpQp-eb_LFimFSrHxNjsRK5FHhXoGTCmGNfMVau2p24MvMlGRSQWio
Message-ID: <CANLsYky79gbFQ0Ogf6fN_7zZjN6grgvTWXprBW_y4N8LLgofSQ@mail.gmail.com>
Subject: Re: R-Car V4H remoteproc and RPMsg support
To: =?UTF-8?B?TMOqIFZp4buHdCDEkOG7qWM=?= <levietduc0712@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org, wsa+renesas@sang-engineering.com, 
	geert+renesas@glider.be, linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 2 Dec 2026 at 22:24, L=C3=AA Vi=E1=BB=87t =C4=90=E1=BB=A9c <levietd=
uc0712@gmail.com> wrote:
>
> Hi Wolfram, Geert and all,
>
> I've recently been working on IPC between Linux and Zephyr on the
> R-Car V4H Sparrow Hawk board.
>
> So far, I have managed to get RPMsg communication working between the
> Cortex-A76 and Cortex-R52 (RT0) using MFIS, shared memory and OpenAMP.
> I've also run some stress tests, including virtqueue rollover and
> backpressure handling, with good results.
>
> Currently, I use U-Boot to start the R52 firmware and Linux to attach to =
it.
>
> While looking through the mainline Linux source, I noticed that
> rcar_rproc.c currently only supports Gen3, while the MFIS driver
> already supports V4H.
>
> I'm interested in extending the existing remoteproc driver to support
> V4H, starting with attach-mode support and reusing the MFIS mailbox
> driver.
>
> Before going further, I'd like to check if anyone is already working
> on this or has plans to support it. Also, do you think extending the
> existing rcar_rproc.c would be a reasonable approach?
>

Extending is always better than re-inventing.  We can revisit that
approach in time if need be.

> I'd be happy to work on this and contribute it upstream.
>
> Thanks,
>
> Duc Le
>
