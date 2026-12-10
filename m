Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796937455;
	b=CGlJzpPjycQ+kAgXkWxdM3wtTaRTnGXN4/F/qtrJc037CTDgvXDhYOnvkvjjWLuPnEyz
	 ZuS/EBLeh7eRisUd7WcTAu4YacUQ7Z2ju2MWLzbzMNOgepKRxkNrLU5AjtsK79yV2gmep
	 A0D8tLceEZyoDC1jZO8z4wbdakv7cdr+bDjaOurDIUcolki+IlPSXcvTnAMPi5Y5qlbMc
	 ufTiLjZKgZJ6HRlBMZJASprWk+pnEVlnUl40Pmhux9WCG/Ow8MqMiNo5KorWZd21e5w3d
	 YUW9U4qTDbVYxNmmfv9oL0K3+bDEW4Jd22RzlbWjHjtv6f8AfPEvZvQVsaINWQ5/j4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GKbzekKRvgh3uIqqBXz6xmjeQd806RRMXf0ysScjaiM=;
	b=y594pnwUuN5dk1qZs1Z+9f6A/A5IyVSpWKAcJ48dCRWIGVeYeAA9fa7DZWcNLPKW+KEy
	 G+RCw8q38t32+06Jw6DvQiNESgN6pREtw9gxUtTTF3Mo2OnVsURudZCRPo4nabkgro4Gy
	 dJ9WNZhOgrKk/yNcKSnWM8qw186t8r/pJWtUNd798haIkxknQEhVr9G0gUxdBnOsnj4yQ
	 7WIkiRzTMijVRyp5BrNYVM50WB2sZWvWyegp1rmPtnZwP5xpHsvcxMYuWVewVIMYUZnpV
	 Vqar0pGsGXhQvO6BFLjGh3sCeLr6IMnbnlb2axCjuVhMquCwwqJtRZSuI85jPSwi3bA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BV39e6Mo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 991A6606A325
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 21:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 991A6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BV39e6Mo
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bb12855c71so10784a12.3
        for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 13:17:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796937453; cv=none;
        d=google.com; s=arc-20260327;
        b=ivHhhzolAoXSCKxf30gdpe1apTLPP8Mqm3vZJfs6Ad+7ZtDOYhKY9wrG4BtZqifwgv
         /C1if2v2THBdtVz0X3dKoBUfKrmieWs1+KLQRiRp8e4MXxpdNuBB+kRpAQKrBp4lbb7a
         00cbi2yd+4Ge1S4eqLv4A42z3Lw766u8mjwXocqE6hGY0FBC2yxcWwKdvDehWV5YY/Kn
         OgPLzKSrCZy1URInl1cUUlbNRxa2DjpXPMqUlC0UPBNqJBAcc7dl57S6Ug52INHofd1n
         r0AoInBDst3l8L4t83SNou5224pLBdG36IAAksKrK9CVWXUpPDSPbvqYa4UsrFjTQBbF
         xQ+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GKbzekKRvgh3uIqqBXz6xmjeQd806RRMXf0ysScjaiM=;
        fh=NgnwLscpsowTVFgg/SiLanK3F7Aq0Tn5oLZVClyYX7g=;
        b=Oh/CHTpjN3zsCnUi4Y36CQ/Gm9Q/UMeZxBExSZ3gSg26oUJWhP+BN088PP5+gVp56p
         7MOyf67NZjo79+lcVA+fBJ8yiqw0gdxdnGBIZlTXJlmqBZxLRQiwlD0ZwZRwb1bZkukI
         04AbLfWyhl/muMYJ+7ur5p0Z0MrGfya8l+ki7Mq3SKFd2IbbzvtgmXcsBOlYePJj2Gv/
         bEbrXKmfZGdpgX27JBYa8YI17G7exicLLe/PJ6k6eaoy/RvwGDjZnvkljQxvdaMuyCXE
         GeppdClaawj8oOJzpytKzuWvdFy/8AoD6ERfEmPQu5JCsZI7LIh9ocp10+NC01BavwTx
         SGHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937453; x=1797542253; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GKbzekKRvgh3uIqqBXz6xmjeQd806RRMXf0ysScjaiM=;
        b=BV39e6ModTZAexjldRpSY8oR6XxojemLVKAM4aYm6vt7DFpF2t625KLPD51dfa5gAr
         6GUkhuEjF3qaKOxDVJnRKkCZ4zptpAok2m9uwfp9zP5MwURr1mJLXQS8REZ4GjySwqD2
         xnHoUNDQlM7zbTr8No6lklVAXjVJBOaDLQqZAViRwe7i5Gp5oX8ADBdAxzPaFh8QccMQ
         ioNlDTSPYOnzxumsC3AHHJzBZ+eABnbcfCWcV5A+3R7IG2No984xXPbXOCHg4SgBGtpV
         WOhi1yTcPhe/qy5ITjVP9R2glJlcdGgNaorSIaXWWi1dJEBTJLjwryBf+X9YUT2uXzGx
         CZPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937453; x=1797542253;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GKbzekKRvgh3uIqqBXz6xmjeQd806RRMXf0ysScjaiM=;
        b=XnPZZOcw3hXLrvlhArxWQQv+bYvndrNz7aT6aP/RqSxFHarK7fdKvq5IZfWEZ0z+W6
         J/iwgmDLv0gnj4goezHkzNmgntZWQhQtN4AXuuYtUHH1YA+ACRIBnYEdgCVG9ICzH9lm
         oUFcJrkH2VVZnInV1nOUfvp/9BhrTGb4j1RGd4EDWQ32xYl9HphiWYI9gulcd+LDT73q
         lB6+T+9GHxGjlm5+PgbsgR4e4bbzKpvzFkJV90I3FeWga/ZnCTyMaEHHTU1ffl2iBeuO
         VkFmWoscZutWvhtJvNQPwn99DhF3986rEaHtr6rL1E+yAjHdKgETdbR86qBjFs47ot2j
         dx3A==
X-Forwarded-Encrypted: i=1; AL+hErF00Ltg6zMXYlqeSlsoEk9FZbJcy5p4Ywq3zRkbCjBBufIMqyVbKidT5FqDpR5Cg5WL9MuwkMur6u+YCqm0P5s3@vger.kernel.org
X-Gm-Message-State: AB4q+uHDEEAj/XwtG2742KhoBvj2cw6j8BAMCflijXRndWhJMvWferJI
	LiZRkP/0jB3vpjXijPdsvScmwA/BREz9gHmEJbC2BbqzSGCl6BLVf8/CZ8I2qWGAfU8ZNSvkybz
	2Fps3BoajQ9Wk0Ie0HX0cQcGnfxkuX7M=
X-Gm-Gg: AZFdTZdSCqsEJzm8iLeagXRDUnoPTVpvTl4mc61rtm7a89G+wtBCJqeFE90hQX6ZtDv
	4KiFJYPFiO+jgCDJbOIVTWOdGUVliqf89OSVdJqfUMwu35/mmuLeNrbSBLHraI0oNTABQPNNUkI
	7MV+O7XVFMZBDtqOdR/6sMOc083uyz8E6iPaAvkJVBTsDNo+srSfSElQd5OVlT62ErukBQzQEXc
	//6t1AJAX34A/huvmBNX8Ynbdb8M/0yBatki8dnAq6JjwsW8F8YYTQnVN/uDThAlyP3BWhspyKa
	eXhlTjZwCB1fFtvBXNtxpDYu7uHvB5qBDp5Ogv/RCs3gZZImdHMJ522oNZbvdYAsgy5PhlnPTkD
	IbrrmohMpFkud2rRFeBVQfWfYAch+/zaoQhkAWi0GfJm3MLxcHykoaWYRafaEuYGAkruO2ES1OO
	wkg8+tSrt//ODSlLXQ
X-Received: by 2002:a17:906:704f:b0:c52:3341:b4f1 with SMTP id
 a640c23a62f3a-c55d0ccf3d5mr31720366b.1.1796937452775; Thu, 10 Dec 2026
 13:17:32 -0800 (PST)
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261029-ti-keystone-rproc-v2-1-7fac1d72f4b3@gmail.com>
 <179449169755.340135.1858110679427620923.robh@kernel.org> <CAOWyW_6RNmsF5=-WosGB=dUKRpmwn0pKOLgFzJkYUXQwRODWtQ@mail.gmail.com>
 <axrLBxGFoF-rYBc6@p14s>
In-Reply-To: <axrLBxGFoF-rYBc6@p14s>
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Fri, 11 Dec 2026 02:47:20 +0530
X-Gm-Features: Aa3M54rUrAibq50omlLto1BTOIJ6ti9buDZiwt6udR17_8paKv3jgZLglYKFqt4
Message-ID: <CAOWyW_4hF7LyrHKKk3_xcJarzQpLHaXviFH+sxzNHwvOVSBv2g@mail.gmail.com>
Subject: Re: [PATCH v2] dt-bindings: remoteproc: ti,keystone-rproc: Convert to
 DT schema
To: Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: "Rob Herring (Arm)" <robh@kernel.org>, devicetree@vger.kernel.org, m-chawdhry@ti.com, 
	linux-remoteproc@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, simona.toaca@nxp.com, 
	Bjorn Andersson <andersson@kernel.org>, linux-kernel@vger.kernel.org, 
	Conor Dooley <conor+dt@kernel.org>, Suman Anna <s-anna@ti.com>, daniel.baluta@gmail.com, 
	goledhruva@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 9:23=E2=80=AFPM Mathieu Poirier
<mathieu.poirier@linaro.org> wrote:
>
> On Thu, Dec 10, 2026 at 02:12:42AM +0530, Bhargav Joshi wrote:
> > On Thu, Nov 12, 2026 at 7:25=E2=80=AFPM Rob Herring (Arm) <robh@kernel.=
org> wrote:
> > >
> > >
> > > On Thu, 29 Oct 2026 04:47:18 +0530, Bhargav Joshi wrote:
> > > > Convert TI Keystone DSP remoteproc binding from legacy text format =
to DT
> > > > schema. No functional changes are introduced during conversion.
> > > >
> > > > Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
> > > > ---
> > > > Changes in v2:
> > > > - Removed unnecessary refferences.
> > > > - Rebased to latest mainline.
> > > > - Link to v1: https://lore.kernel.org/r/20261006-ti-keystone-rproc-=
v1-1-41f7f078b44e@gmail.com
> > > > ---
> > > >  .../bindings/remoteproc/ti,keystone-rproc.txt      | 182 ---------=
------------
> > > >  .../bindings/remoteproc/ti,keystone-rproc.yaml     | 126 +++++++++=
+++++
> > > >  2 files changed, 126 insertions(+), 182 deletions(-)
> > > >
> > >
> > > Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> > >
> > Hi,
> > Gentle ping on this patch, Rob has already reviewed the patch. I just w=
anted to
> > check if this is good to merge.
> >
>
> It no longer applies to rproc-next due to this commit:
>
> 210278ab8b94 dt-bindings: reset: Convert the ti,syscon-reset binding to D=
T schema
>
> Please rebase and I'll pick up your patch.
sure, thanks.
>
> > thanks,
> > bhargav
