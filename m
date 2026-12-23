Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990916;
	b=DEZprAYEdIgqOLddrIIkRUAciqoUbmYDBHHGUDtMc8vgc8RguMmk8I/bERo/PrYlt5mN
	 q+yE+IJNartfeTH9XxpiUolnvzIda9tVTexXT5aASLk6knceCeJlfRF0u5yxWsQVOypDJ
	 yXbuLhyMEHNATPpyPuqjdCFQg4aAJpIboUTaGlE1EwPx4F48uFqowG9r91n2C1ccLyv9/
	 Tv6rhhnh5qT8LR63QKLTicLDV0C+GHe7xZP04Hka8g5atg/Ft/UNkHIhBcD6G5JJ+Dpr/
	 p2MMNKSSXMY7NQ83UL1Ppj1wnlpYzTTbfRLWfQH4U3Bw8xeYU4bBUJkRulBX0pu9nwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1IPvFtSDq4XaeOcAh7YYmbFz+HObNQzu2X06XIVBIjQ=;
	b=KJ3ASZ1T6Hbj1E4uG6bQmrpcGs4NPfi4Vh64p/6GUdHVf5W91peoVP1sC/7ojUZiVIAM
	 SVs001GiyadiuTdm8O2noiMhreRSB46ZK8gIkbaN1DI8VF6QjJySopD7EwGDk/okieHSP
	 tHUD2g1cya3pc0cW0h1dlmBVZjAbERP3rNeijDCAy5dfllIr3rRFtDtckde/1hDnfoWAC
	 /kuZRoR4QyaMYkkBsfQXULVgjyfD8iXjdM0IHgmjepggN0ZIf+Xyg947+S7VnGEc1GxC9
	 7gDme04JRXkQ5Z0VcAvkovBukFtZa0vYBYrAEfvXKo1TXFA8l9jrGrtCsUmXh7LN3aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=E5Hav4iB;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EBAA606A333
	for <linux-remoteproc@vger.kernel.org>; Wed, 23 Dec 2026 01:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EBAA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=E5Hav4iB
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso1574879a12.1
        for <linux-remoteproc@vger.kernel.org>; Tue, 22 Dec 2026 17:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797990915; x=1798595715; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1IPvFtSDq4XaeOcAh7YYmbFz+HObNQzu2X06XIVBIjQ=;
        b=E5Hav4iBHcjyiPL1W0DvkxwyaETsc2v5vUJPn3l/pzxHY/7/SWHk3q6Dvoe+u58uA6
         OI737ELqVrrr5S+vMBI9f/u2TyWFIx4TG2QvVIZvcyijXACHoEqRxFTip3XseKRMGYUV
         ELEM2BpGDb5g0+SNXgp2+gjvpqAlSNong9Ztp1GqYPhTgiSyaurOXh/BFx1/RELKC6Tu
         mHLMhDsllqtlpXLQt0FskLDS0jO15q/9+LUu4mq6nUbEsmckd7ipLU5bp8qeD9eTsnq/
         tPXFhY2Rg2djImkrVoDys8EAT0iyF1pJgmsgvmFLk2KJdxLUBSwGk0eJ1pWo00Zk7SdJ
         lrOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797990915; x=1798595715;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1IPvFtSDq4XaeOcAh7YYmbFz+HObNQzu2X06XIVBIjQ=;
        b=n+8ICHoXQZ19HzkNWn3jmU/JxRO9wQmPNCwA3iWpQEzxRo/McO6lvZci0EP66sqbR+
         x04Tj65Ao1HrkwdnZ8IEfMNwL+Sg+KYuPaOyMkJBuvUcKwCQ5EhlbrOnrPD5Mkcrsfj+
         ywPd1SxttFmcrBZj3irJX9fex2kdxpStoRGFTnPnogQ8JTmO0jTfOq1Afc2VoGoR4Z6J
         bz03MK6YfwTvP7fiLWP/IKgrLrZzleb2WtYfyG1NEtk4NCxCZ1f+JRGM1TNHTnon2Sej
         VIVhB9h162Ncpmy8j9qEEMpKGqpPL/DyHg79nXHLLcKE+rMRNOd/vmr9y3+LzydDtrW7
         aVWg==
X-Forwarded-Encrypted: i=1; AL+hErF38/8LHQsWyLu2udQjIBectKhn+1zq+e3aWsg1yGdWVg39n2vPudTe2EjpCD5DSzc9k9ZAWokl6ruJzZn13z+R@vger.kernel.org
X-Gm-Message-State: AB4q+uFEvQWio0o00tpPTc+Wkp9U6ggiBLWFQrmTag6XI6Rf/JJC0JGp
	naB7n/bwE2H7j2ABpOkIbA8iv7mLR+Ck0EvJNSXxFRPQ7NMpH1oKyJox2ZcOXnCHQg==
X-Gm-Gg: AZFdTZcY8x4rE/7u/81kFb+kgtEnBCnSlKDYdK5ytK/mIa5tgIy3QmDccqz3GS0u09k
	ibkncI0YqX+OYjzhpqePA2e/1g2bkbZPz87Tp5ehRH/Mk5Y6sKlcZkyf07XlyaVqhxqGu3spsxt
	5X59hgEnTKRVPuiOxcaS9TeOtlbwKUGIM/aU1mKDGqNEtdZ/yCDHWFSxOFwm5y/gOTB/0CRXiR2
	DIlsqbVLQh+M4RiDxsf07JeuZvClgSTt98fzZo+EDq6v61VMh4fxXg7KHiKKYhIFqXHFdpzROM5
	U1PGJO3q559SCFrJ7EsLYTEX8Kv2TGY8EQu6wq09qdkL938fMc/KVKA8IyqNZ8NWgFK9zLdxtkH
	rFBDnDOk/Cy9QuebWAiMVfGjjEARdZGKyz/Da6jcBDKGuDQ5CatBTseIiH9Cs7L608gvaWFE3hY
	TDOH9fYV9E+ETRn9tlRaM+UFcNQYBa/JAcINIZx47h+LcPocPhL3mQjD0bSZVTStUHDV73u5pPN
	oHxDibx7ydHLgFPiJFQ5FgcKsHOEhheCBttIklewEK/RtANd6DpcugHdrrXskNDzQdHJvpUXcC3
	SSBE2MiwmY0vxcctwMcqSszwuMU/Khvn31edtdS5fwCxcacpxRjtpEDPawyHlC7zdpBQ28g2BQw
	g0QNTRxdJLnkRyEDsHS25/RIJGb/G8GTyfEZT8fBOr4/4CNnrclmE+Pr53+15Jb+WRM+Jbma2a0
	GEPl7L9tHB2SdMLLWuFYdWgFzW/G29KZvo+caOm8oi/gQxoltVOqRPSEmLZ23U0SxYHkdSJW2ce
	e0iQTlVjvuLaU5ScZa81tZ5Xik6foBPyQwJOtSTa04y54Dyw/orOV8WNtjUDdi983D6pLwfQbDM
	G4GTQ1Yv2BmXF4tUclD5EpG9hgeuwyLbW5Fh8fU3PWxpIPGhwPyXsB4=
X-Received: by 2002:a05:6402:2422:b0:6c5:a534:9ed3 with SMTP id 4fb4d7f45d1cf-6d2ff301f01mr2544620a12.20.1797990914566;
        Tue, 22 Dec 2026 17:55:14 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d1b2e7dc0asm1712849a12.27.2026.12.22.17.55.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 17:55:13 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: andersson@kernel.org,
	mathieu.poirier@linaro.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	mr.nuke.me@gmail.com,
	linux-remoteproc@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] dt-bindings: remoteproc: qcom,ipq8074-wcss-pil: convert to DT schema
Date: Wed, 23 Dec 2026 02:55:11 +0100
Message-ID: <20261223015511.2732928-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223010715.2061076-1-julius@bairaktaris.de>
References: <20261223010715.2061076-1-julius@bairaktaris.de>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, 23 Dec 2026 02:07:15 +0100, Julius Bairaktaris wrote:
> +  reg:
> +    maxItems: 2

Please skip this version. Sashiko is right that it rejects valid QCS404
nodes: the driver uses "rmb" and wcss_aon_reset only on IPQ8074. v4
describes registers and resets per SoC, requires interrupts instead of
interrupts-extended, rejects cx-supply on IPQ8074, corrects the TCSR
description, puts the clocks before the interrupts and adds an example.

Julius
