Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795943352;
	b=RHC+rUxl3NA2faCGKwUY3MlyNRP88710xX2M3b+lYjkibe6YI2Eu/gYTHGabsE6hReww
	 K0ItMGeli9snzMDtCkYKvQd7ZPYM3iX0BP1MvMrTodPZTzVYStT+s6/KjMXTmXX0SNp7S
	 7UeS1UEwer80g5+Sel509hxx3SiCA+e1icw812lNEukJRQLMeTnlcezCyu9KMgcfPczF8
	 LALfAV/FiHdlUxRm5Psdh5Gk6TeSYPZ9h80FjY2Zzxews6e2bvjZqk+SWd6zcyzd2S9nu
	 wrhZcXhkosSfJqxiATT79Z6PBbBZ8FV74n13pwP7JWd9Pbn8X9oO1qAtEpUy0CdIVbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
	b=TdTtK75XeXVGJJtL3bQtNo0+GzFsYNwYA8cpT1RtW4b4LGBlWkTRPEvVBzzysL/xal4+
	 in8fe6OUdWUYr+2zfJvUVSWKA63MzUop5z4HbOg+uuVTbnmhhiihd7n+lEK9iDxez6p4d
	 11zyrALpPyHwiCnNLp+tOHFtbC171fEy4wz3D1ZiyVUnJuPKGcWLHvjSHEL+xq7cvFQl8
	 yttfvsxae0SH/a3zyj7NJXWSyqNTf0m+jJ93u6F3jhUyVrONvxSSlMDHoJWeSENgVLNWq
	 7nPXlrZrtGa9QDw8TtpBltj77aPdYp3iDRnPlE4WI/w9YhBXWXmUejjF5kM684qhPAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TWGjHOjk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D617C606A32C
	for <linux-remoteproc@vger.kernel.org>; Sun, 29 Nov 2026 09:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D617C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TWGjHOjk
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-930c0f9c1b1so1009225285a.1
        for <linux-remoteproc@vger.kernel.org>; Sun, 29 Nov 2026 01:09:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795943349; cv=none;
        d=google.com; s=arc-20260327;
        b=rpMChsMw6N8nskKns5loelxxFeNALmo0afIHcK8xYsPofAVLUSGLp7ktlJLHmhXq0x
         cbhQgkg+M4HcILNk25Tb0mekLZB24RSX72J1Cilv0FCE5cGem0bFfmE3DvgLbjonHl7d
         Ml9O2frcvD7iRkBf/duGgSOMCVOrcFxDfzX139oLPxOJdpih7/ABre5pL6ExvyTtGUZj
         CG0qDAVn0zYHhtaFQNhTleSL+wjQMTUpIdljxbla2zOagO4lk7vEHKlWHu6KUmoie/qD
         oJrsZj5VI32+TE8fZwYuH+MdpPWOZxQplqZZTB1rMBM4kmwBH2ECBOPXjytSkjQdVx2y
         CZ7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
        fh=iIfkElGZNgU8vOPmc9UdXamxJ4BP6Md6TOMKZ541ijs=;
        b=P+zOSSntgobfI958Y4H2JIj4bGP2E7sN/3LuRbDJGh8Rwx8x1bikQw/OLTzuN6fY98
         ZF3RSQZrn9bHY2m9eTKqhYpairLdOUbMUOqJYacqClZ3P4jk9uXiOyY4aioPBosGn/A2
         GrxGV2Fq971cjTX26n0ZdI2jLl3gXCk5YItGu9PzHAlL2+7+ZLY2LiY4FWlzqaQ2ISyJ
         KXiOisNgkVmINCnHavMbPlEqszKaWj8KruUo7HORiMrhmYfVGokBVo0U0rP884irycMY
         eemnjJm/8Z5N4C2YkTqoVaSK/GouHO1WknV6WzwaPx2hLJQrbM440StoyHwSqIQA81ee
         7sMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795943349; x=1796548149; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
        b=TWGjHOjkCyh8i1LC9v2HrvjXDrVe8PeuAUXDz58x9noe2aBv7IssmWCGYT9rV4eMDw
         tynZD8QR3vYRGJACr64LfbBn0YHCQfJQ2ErprG0QxbifAs/zho8w49s5P1ewmUKSblB5
         23KmD1XtFnA9mndzmFBcN7855CEMpgOfu87xcouIUeQ/ceCt4irzFCdHXTHCbXbH/xNu
         dwFnBnqrMTEQQnLp/kAElZb3z6YeWahNo3b3xg/+YSx7N4G5WjnfdgVKewhr5oZhkK8Z
         ZXq8LKUcuNtAX/eJ7RFUz/70Eq7v7M0fKnvy6QJxl1k9dRnOXBdyRIMFSMLz5SHKvqmY
         FbkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943349; x=1796548149;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
        b=BmN7Rki2jX5A0zJU2NXhTmz8eIPtf4EJxP8TtOie6tWY2CUFnkFwMHcsK9c4Eh0Fuh
         8nJT/z+UbUE8AiVXT3xtr3F6pbaxDD6d2k7eF72/CsQOJcDxaKT05/2HbDP1MGq9VY0Y
         nx+kUG/7qDA5Rsr68tFCoQulYP5gwYCBfKMPObSqho1t8DysAUExlTpPuhCwyGAPsc5N
         zWxlzly9EmMKi3TwbpZRqxC/j/lA8I2Kils8vZEs8NCtLzVxVDUJ0KyGCy1aFHcm+Na0
         y3XiDk5mFOB2fquQsKt/fxxDQM4i7cxwfy0KenVUZ1lWWcJbydS3cy6dKYGf16jPNnlK
         tRBQ==
X-Forwarded-Encrypted: i=1; AL+hErETMlWLybiFED2ahqtuJevO610+eNUbaOHioP3+O1+iRTh7CtgExlkpW4FW3boskE4gW7MLoKPOJY+PEkDPf6hq@vger.kernel.org
X-Gm-Message-State: APuU4Z9H+nYnw3ftTHoYc2RaM+FAFRjMGLRIzxXeXFPKZ7rQf66k4e4z
	cATe9fzJcTGi21x6zcbRu4EoA9bo4mVwQLBOwBBlfpgUUcllaECzihO3iWgsUO9DPrlRqrihSHc
	O7uHLENs5y9oyb4jmxE6Q8TaEPQw6mOwPOIxqhQxtxA==
X-Gm-Gg: AZFdTZcoloVs1vFqetlsPNr1S8nk8Yde8hYvMW4PW3kohWR9HJX3pygigE3ZOV63MLy
	RByTCCRJi7Ml6LlpQftahVahsxL235pKBUC34W9lZuiNIKiJCqOdb9MqykpxEEl71mghMEnHUh9
	UPChX5CXbZ1aTfpBSi4NZOTv/LiKQyL5WCtlzcBk7uw70Imw6qEjW7A/yBBpBMvo54hCBA5uH6A
	daKETn+Gps+EsA50N4iKaWQHHyegwpHJ0AP6MFf33CGX9sgb6RvFiriu24fEe50Dkb5eIzI1kTB
	YaVL/LIZmFT1avfUaWNFLas79gw30ixkZv2AVkCTfaSCJ1jTZDnnncccUwDCb/WY/JgA7AnEfC1
	zO59m2gvHAuAMOFpyE5FzIP4gYcRbwvFKz2m30xqL22sW95eQfEIHmwEabZZ51plEzaB2Mg+F2b
	7SlWGkGPp7sMldL4DIxqw=
X-Received: by 2002:a05:620a:2856:b0:949:873d:3dbf with SMTP id
 af79cd13be357-949bab58cebmr5607247885a.59.1795943349594; Sun, 29 Nov 2026
 01:09:09 -0800 (PST)
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023-thames-v3-0-3ab40aa17157@tomeuvizoso.net>
 <20261023-thames-v3-3-3ab40aa17157@tomeuvizoso.net> <20261026-encouraging-musical-piculet-debfeb@quoll>
In-Reply-To: <20261026-encouraging-musical-piculet-debfeb@quoll>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 10:08:57 +0100
X-Gm-Features: Aa3M54p088p2E6A7GgcpyVfXAcHpn3uSf2z8DN35tS-j3XUAwdabl24tI07yYyU
Message-ID: <CAPsqS2Rapsi407Eop8D+SqujFvc=8H1207r_B5=0G8skdMFs8A@mail.gmail.com>
Subject: Re: [PATCH v3 03/16] dt-bindings: remoteproc: k3-dsp: Allow
 referencing the timers' power domains
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Tomeu Vizoso <tomeu.vizoso@gmail.com>, Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
	Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, Andrei Aldea <a-aldea@ti.com>, 
	Chirag Shilwant <c-shilwant@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
	Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Jani Nikula <jani.nikula@linux.intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, 
	Markus Elfring <Markus.Elfring@web.de>, Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 26, 2026 at 8:51=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On Fri, Oct 23, 2026 at 08:39:28AM +0200, Tomeu Vizoso wrote:
> > A firmware may drive the core's timers, which need their power domains
> > held; the remoteproc driver does not hold them, so let the DSP node
> > reference them for a driver that attaches to the running core to hold.
> >
> > Assisted-by: LLM
> > Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
> >
> > ---
> >
> > v3:
> > - Initial version
> > ---
> >  .../devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml | 17 +++++++++=
++++++++
> >  1 file changed, 17 insertions(+)
> >
> > diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rpr=
oc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > index d6319c8e96f8..80eaef0a19b8 100644
> > --- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > +++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > @@ -76,6 +76,23 @@ properties:
> >  # Optional properties:
> >  # --------------------
> >
> > +  power-domains:
> > +    description: |
> > +      Power domains of the SoC timers the running firmware ticks on an=
d
> > +      times its work out with. The firmware programs these timers itse=
lf
> > +      and makes no power request for them, and the timers' own nodes a=
re
> > +      reserved for it, so nothing else requests their power; a client
> > +      driver of the firmware holds them on while it drives the process=
or.
> > +      The processor's own power is managed through ti,sci-dev-id, not =
here.
> > +    items:
> > +      - description: power domain of the first timer
>
> first timer
>
> > +      - description: power domain of the second timer
>
> second timer
>
> No need to say that power domain is a power domain.
>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Thanks, but I decided to have the firmware request the timers via
TI-SCI, so this patch isn't needed and I will be dropping it from v4.

Regards,

Tomeu
