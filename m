Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918027;
	b=kp5vPh2XDqveBJgs1193Y9J8Y+4p9+JxCpknLeqI+lmFCYlhIgdJaVRMGRCpGRsRGRTL
	 l7oLUzOTdvtBDDtrZaTMOipHGnKl1N01Ocg9vLoE1c449b8Wl8Gu4OwfvNOmjAovsi4Ej
	 rVw2ojFfD3E101Y+AFepJYfa4lfSl7ziTyECmXbOkclfzHgU0EaBycXYLIoZxyVTCtXYx
	 hqsui4YrMMaMu0Rjl1QCaVfj3y6ak7LwWbjRWmzMPRdJ1RSfAicf4E3qlVWL2OLWT+EGY
	 ngbGFpwTXlshhANCIrlGP9CTqvvpTbzr71wrB4D63kILKGUm5dpKX0YlJWr/CywRbTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=Uymlm27c7/vCneTBN0+MM2lRwbXoNUnzes+M2e6Tqa4=;
	b=eVDthHIpbHuRT3Hai7fWV1ZdYjzo9TzqiQ6H0C86y22R0a35VE6RO2Q4BdIVd7bWIYhd
	 vCqjWZkym8zMDpq6aVjphjtSNL1X5kqEq9yF37jGdmm9Lxoilf5agYcFzPhiwhtQgjYwH
	 F9vJaXXcfwQLlL3LJcrEsKS+mrLJIavlVaeOejiM/tDEBj3XiexJcpycml/AZ7FA9Okr2
	 hTYMbmeZY+sOhgrfci3OPuVYOyt3ji6Wkp6ucKOrH4uJcxvt/QEAZMFcFeQ4lXU1mmGis
	 oMMxV9I9sZWNpV9WLJ02rM2NF4ohjJuotznAj/9RwPpu0ZiAKJSe2ERBNM3WMhz8Jhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JapIedT9;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EDB2606A31A
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 15:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EDB2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JapIedT9
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1358220b3a.2
        for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 07:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796918026; x=1797522826; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Uymlm27c7/vCneTBN0+MM2lRwbXoNUnzes+M2e6Tqa4=;
        b=JapIedT9eu/6y75JOKqA4FcCdxzceLnrf6Ci+5ruff7kgYUklt5dSCJJzZuCs6R4Ty
         /2yrXPad2P3zvTi3FvIT+arqIrZXCr4hEQyioKvqFMtQ63DlYzO+nRjOLgbyH6Tx8Ni1
         v6WTE5/qaL+tt3bDJA+1qfShIeUn75pY7LMbR2ji5WZP5kZJtfn4c/d9syTJaW4x8VoC
         qaOX0hF8205/ErAqxT4JYXAU0kTtFLKRR0hAF/sHEt2T/pMlcLHDpgk3lBzx/9iIbBCA
         52JfobYGokOhNzDpsV/u3c3msMbEP89xrNbb8yMt7jv0F5fJJmZGINSYyDZ3pkVivfVv
         z0Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918026; x=1797522826;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Uymlm27c7/vCneTBN0+MM2lRwbXoNUnzes+M2e6Tqa4=;
        b=LZb8q+LaixZu6G8YNi2haNUfre/mcx2hBrOwVlG+UBI851gyc9jmScZlR+8tQud51y
         b4cTBddH/dTeeKLlp+6ivqYFkmf93D8RYVdADYVEkpD43l+gN0gvyHYwLOUDMydblRtG
         JaLTQQEDRZzzAuTbTXaDyF0vYIg5fZgD851k7tMUxbHEGTxJ7ucYr5TC7uCojWhuJzDR
         KCXyzufQM3Bnh6VuSdcDHqrtPF6BDytaCRDsZ2uZfy07Vt4U7PndjNdqG9LOgKdHZ71W
         fExZ53AY4/qCzUGyd2fPxgcdyVFVDnIMjDBuKkOS7cdcoEuvM0CwFEszr/h4ldp2qdjO
         7vSg==
X-Forwarded-Encrypted: i=1; AL+hErER7jPWCXMNwSVoT6mSmRYT/kXUva3QWQb8TaspWMgCuGwbnJGLq9ZOsPRW0pVAfE9MdtD9Jy8uKdDazEUEWcxs@vger.kernel.org
X-Gm-Message-State: AB4q+uHUBI2jxJxn217FYUQhqD6PzXTHJ7v608+OY88ww9Ub7LrWAPKn
	IDdiu7/ANG+1lU1CBAJG+zlf4ermnECmWx9CYcqFXqe95in/xq2mLBTxJFMgxjhqSdw=
X-Gm-Gg: AZFdTZfXmI/Lrjv0yPBuKWk+5qAdXDcvx8Bby+HJBMMr2aXpIrQ5LPb3dAs+r+m+Vwa
	Q7kB+ICSlPxIlIrUtCCqPqEa4Ae6N4t6y30ZyYqY8EYjQV+mbxcRuahtDzIWAynb0pKhWbNzgWj
	vou81BOZdi3LAF/fcxlvkVlhLFCQboRmtDu7imIIkCaCxcOM1Rvqwn6piN/3H+OKRy/C4PGL1kn
	e5g4qfozw8pBOAflMJ0uPUR+IB8QTi4UK3wdIwWMJKMYAV6i12ngKodBpw8JMTKWAEr8GSktkLT
	GlHh/v5myE6759+o+Sdhy3VGHRrShpdpjVuS/Oz7rLbYvXLZl05F8cWbeimaa5ODC8hn7HV1QZW
	oNReHu3JdWnIE/6fq72YK+tbGcQ6UASmGnjBowRjRPc+aVXlrAOp5WbN/jnM7E0TU+GLbV3Lp4U
	PbvpW4USl6HSeUabUUgZjdip9CC79q01O/b+7zAOLQhdMVTn3I/G9V1Da1BzMeH2Qopt+KPe4TY
	dtq5jljXoWmODf89oK3Ogaiu5kMXQWeu+WvcqG57b+xV8zN1ffvzP/KgjOXgE/YNIXcnzjzsNyw
	kJBl00Z0v+XPpd43kiSPEzpO2GcKmPQW
X-Received: by 2002:a17:90b:394c:b0:3b7:e593:8b10 with SMTP id 98e67ed59e1d1-3b86f370315mr5954530a91.9.1796918026420;
        Thu, 10 Dec 2026 07:53:46 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:92bb:9c44:398c:65a1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d357b68sm4596480a91.6.2026.12.10.07.53.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:53:45 -0800 (PST)
Date: Thu, 10 Dec 2026 09:53:43 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Bhargav Joshi <j.bhargav.u@gmail.com>
Cc: "Rob Herring (Arm)" <robh@kernel.org>, devicetree@vger.kernel.org,
	m-chawdhry@ti.com, linux-remoteproc@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, simona.toaca@nxp.com,
	Bjorn Andersson <andersson@kernel.org>,
	linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>,
	Suman Anna <s-anna@ti.com>, daniel.baluta@gmail.com,
	goledhruva@gmail.com
Subject: Re: [PATCH v2] dt-bindings: remoteproc: ti,keystone-rproc: Convert
 to DT schema
Message-ID: <axrLBxGFoF-rYBc6@p14s>
References: <20261029-ti-keystone-rproc-v2-1-7fac1d72f4b3@gmail.com>
 <179449169755.340135.1858110679427620923.robh@kernel.org>
 <CAOWyW_6RNmsF5=-WosGB=dUKRpmwn0pKOLgFzJkYUXQwRODWtQ@mail.gmail.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAOWyW_6RNmsF5=-WosGB=dUKRpmwn0pKOLgFzJkYUXQwRODWtQ@mail.gmail.com>

On Thu, Dec 10, 2026 at 02:12:42AM +0530, Bhargav Joshi wrote:
> On Thu, Nov 12, 2026 at 7:25 PM Rob Herring (Arm) <robh@kernel.org> wrote:
> >
> >
> > On Thu, 29 Oct 2026 04:47:18 +0530, Bhargav Joshi wrote:
> > > Convert TI Keystone DSP remoteproc binding from legacy text format to DT
> > > schema. No functional changes are introduced during conversion.
> > >
> > > Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
> > > ---
> > > Changes in v2:
> > > - Removed unnecessary refferences.
> > > - Rebased to latest mainline.
> > > - Link to v1: https://lore.kernel.org/r/20261006-ti-keystone-rproc-v1-1-41f7f078b44e@gmail.com
> > > ---
> > >  .../bindings/remoteproc/ti,keystone-rproc.txt      | 182 ---------------------
> > >  .../bindings/remoteproc/ti,keystone-rproc.yaml     | 126 ++++++++++++++
> > >  2 files changed, 126 insertions(+), 182 deletions(-)
> > >
> >
> > Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> >
> Hi,
> Gentle ping on this patch, Rob has already reviewed the patch. I just wanted to
> check if this is good to merge.
>

It no longer applies to rproc-next due to this commit:

210278ab8b94 dt-bindings: reset: Convert the ti,syscon-reset binding to DT schema

Please rebase and I'll pick up your patch.
 
> thanks,
> bhargav
