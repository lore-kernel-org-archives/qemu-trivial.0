Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86DB7606A32F
	for <qemu-trivial@archiver.kernel.org>; Thu,  3 Dec 2026 09:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJ3ZhPD8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-trivial-bounces@nongnu.org>)
	id 1xZ3IK-00043U-HD; Thu, 03 Dec 2026 04:40:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <drifabdelmalekmohamedsaid@gmail.com>)
 id 1xZ3II-00041t-9L
 for qemu-trivial@nongnu.org; Thu, 03 Dec 2026 04:40:02 -0500
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <drifabdelmalekmohamedsaid@gmail.com>)
 id 1xZ3IF-0002at-Cm
 for qemu-trivial@nongnu.org; Thu, 03 Dec 2026 04:40:01 -0500
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-c515369b627so1623007666b.1
 for <qemu-trivial@nongnu.org>; Thu, 03 Dec 2026 01:39:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796290797; cv=none;
 d=google.com; s=arc-20260327;
 b=UqbX3ZQ5m5jWqvFZwwodQWQ4YkQoREb4Hxh6Aob9ng0qtgiTFjbSq9Y7LEEf9ttG+9
 u+2DkVo8lxgBGIobi7ceYdU7e0lUcALPGagea1sspgKa0q5+j0OZRHTIEwz8JUL/zyf2
 2nJCyXxhXciJfTK1uEhw/dvYzhPJDLnd4gqsxnRGXzPzfggAEg/QbQh35tOxmjjcwUVl
 u/21WT6tFpZka5036VMORAdcexV2hm0ZmLDEEfTg5qXJNJUna3trpiCGpzxZWIpOyZbU
 4EFDS05UhyVMN1CeE3ReGA+4V1gFtnpI7eY4Ee4fRLGCuZMH9gcI2Jg/C8iXe5KTe8BI
 6lRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=6o9OQSMmF7qBS5l53c1Cxpzy7ewhTVi4A2BB44kEfSE=;
 fh=Fu41aVnighvErzeV/fUicCN+S4My/0TGf987fO7Doog=;
 b=srmCOEMM+qKH4vyCmakxfhW65oTmX90oGPxzdK59B3FY5+kpfzdTVvGpOXCIRDUezU
 Wi8J1CYdEVcTAw7LwcRc2trxMQjQiS9+UyLbBe/emUA1Pt9NgV7DkOWcCIHLpf/wcAGO
 9CEUTLApjfsNF3lVWo7jw8USD19Sk9yJ4vCSXYud1BzNp28GIztec6MMbswxwaBK0mE4
 SNSXOePs3p4fJsqUmWb1NJdbNXaxaPRYZp7NPgvMrthGcDqGguIxCE2NIz5XbHWkmSTl
 UASYvD4F2XgPrUt9Kr3mNfaJEJKMunR3yy9Sxe+bPje/+aL7fJHmOm4Oh9zreyK6oVll
 E/HA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796290797; x=1796895597; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=6o9OQSMmF7qBS5l53c1Cxpzy7ewhTVi4A2BB44kEfSE=;
 b=kJ3ZhPD8Q9Rqxw+yU+wiC/D2b8/P7Wsn6R+e1EEZwYoq6N8oDdpbWGxKgL+z+SA/ny
 o2IOMDzDCJW9y4yyY+GzFAsLgbFZfihTu21M3BD8jsDJs/cT1Ah/X4PbJWn7d/jJjP1l
 sEH+Nmzmfsn2bvCwSrbUIgFC6J4pJSr/3NOePA1jafZXxI5wPAdaKZ5eybN521XRz0x6
 gKTBp2mLHbIX+aYXT3AamfGqgDHE3SUfyTAnQAhtHwJJnojXteSDBOkj4Q4Bw4EG+FKM
 +8DdifghV+rnYkyMI++Q1MCRvYq73aOz3x5NdMkuhQg1YdqobjzgLVAhzJ2W8QL/uYQ6
 kT/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796290797; x=1796895597;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6o9OQSMmF7qBS5l53c1Cxpzy7ewhTVi4A2BB44kEfSE=;
 b=QhA23dUPM15deaFRUu3Fo7WfGYZu9+HeEfe33SrV1IFItYpg00eLktpsK1XKs27gCk
 sr2Mh+01Ex+xopWY/UnoVHF8MeU4uA5m0FflCW6YN8A86a5MnUJH+27iEV2fxfsgsW94
 BqXbHXLuHSMvSKC9WuzeW0uQqfTG7NBs9KbJy6G/3C7IqDdhmqF8PUiQQVnAq5YXPaeq
 SM+bBph5gRd3ehuZcMac0AvLpwDhBW+Yq68jMVGDHqi5z0xkGk0VwLsxdbYvRIIgt1U8
 lQL84tA41IV7DznzFeU6ESxb2NOzRBprRxHy8aObM1JgF4fP8ztRoAtsE89k+af/syfJ
 Dc/w==
X-Forwarded-Encrypted: i=1;
 AL+hErG2yzKN7q8JbkQ0I6uClKJdNcCpuqMbMmr1afDQ4BalIckLxZYYFvud45QvzwAeGx7lgltMdwTy8/7n+TM=@nongnu.org
X-Gm-Message-State: APuU4Z8Xf89S5ijRONauDfGIRtAI+02jk4GPi5LDEoviZsbhnWnCT9DJ
 GGBUwm4KfTRQ9yF22Bg1x0dQbud9n/h614/5ZOHUxOEzLqvC2b2lIVIM7E3OSEZX/dWzPWrncVF
 S54i6BFkv25sOHRqA2lzAYEH3wCfy+yM=
X-Gm-Gg: AZFdTZcSAKU2sCXUqW4D/q0QCPdFQzD6Qt9V7vwSmYoCji3js91e8AgimFRQ6l+MB4E
 TThi5Mhe5/CnHjBQjv+Qp/hF87VHH5r7+EeYKzagJBPkGgkuhp7aG1JQXAd6umF2ix4XM4jTwO/
 bw3SHM1vIvXh9uDlpszxdGBlJc0NbsZT+0aT/9gAk7REy8X670lwS6VaQ7KkggIY85tY6sSfXHB
 /lD3vmbMGA0xQnAlclk57P75VjZt/r6UaHsJfyJEIIlm9lrn4HOcLBwVx6oXNzfMUXja/oB/IkT
 RuAA2T4qnzF3YjqoTHG73WezpJVpdpJjCxKHgAmj4RGHE849hr/tBnJDfHyaDA3+1ROInZdnyio
 E8SVoT+G/73kSr3yd69YXvCkvoixi2IPs84u1W9H48OdIeF//cMotaEHkJ7J2vTswGkdR6wwVwQ
 70icC14n6isEY1kWSStfLumi8JFLwU9MkppuByvHA=
X-Received: by 2002:a17:907:b053:20b0:c49:8fa2:4a22 with SMTP id
 a640c23a62f3a-c513acaefdfmr2408140666b.41.1796290797346; Thu, 03 Dec 2026
 01:39:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261128103100.357-1-drifabdelmalekmohamedsaid@gmail.com>
 <8faacf4dcfcc5af8f16f1750be46c7e4eeac9ec9.camel@infradead.org>
In-Reply-To: <8faacf4dcfcc5af8f16f1750be46c7e4eeac9ec9.camel@infradead.org>
From: DRIF ABDELMALEK MOHAMED SAID <drifabdelmalekmohamedsaid@gmail.com>
Date: Thu, 3 Dec 2026 10:39:46 +0100
X-Gm-Features: Aa3M54poys0OMTaBPZDNyH34p_hsOy-We0a7VEu9wjlik7PfZMQi8svW0aK7sCs
Message-ID: <CA+xk8n_GBcPUzaM9EWdSs2Okro++zCwJnvmVHLaaMAA94m04Pw@mail.gmail.com>
Subject: Re: [PATCH RESEND] hw/i386/kvm/xen_evtchn: use lock guards
To: David Woodhouse <dwmw2@infradead.org>
Cc: qemu-devel@nongnu.org, qemu-trivial@nongnu.org, 
 Paul Durrant <paul@xen.org>, Paolo Bonzini <pbonzini@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>,
 "Michael S . Tsirkin" <mst@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::62e;
 envelope-from=drifabdelmalekmohamedsaid@gmail.com;
 helo=mail-ej1-x62e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-trivial@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: <qemu-trivial.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-trivial>
List-Post: <mailto:qemu-trivial@nongnu.org>
List-Help: <mailto:qemu-trivial-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-trivial>,
 <mailto:qemu-trivial-request@nongnu.org?subject=subscribe>
Sender: qemu-trivial-bounces+qemu-trivial=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello David,

Thanks for the feedback, I just sent the v2, here is the lore link:
https://lore.kernel.org/qemu-devel/20261203093851.11510-1-drifabdelmalekmoh=
amedsaid@gmail.com/T/#u

Cordially,


On Thu, Dec 3, 2026 at 9:17=E2=80=AFAM David Woodhouse <dwmw2@infradead.org=
> wrote:
>
> On Sat, 2026-11-28 at 11:31 +0100, Drif Abdelmalek Mohamed Said wrote:
> > Replace qemu_mutex_lock()/qemu_mutex_unlock() pairs with
> > QEMU_LOCK_GUARD()/WITH_QEMU_LOCK_GUARD() in functions with error paths
> > and early returns: xen_evtchn_bind_pirq_op(), xen_physdev_unmap_pirq(),
> > xen_be_evtchn_bind_interdomain() and xen_be_evtchn_unbind().
> >
> > No functional change intended.
> >
> > Signed-off-by: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@=
gmail.com>
>
> Thanks. I'm not a big fan of the lock guards (at least, not
> retrofitting them to existing code which already has traditional
> unlocking). But if that's the way we're going, so be it.
>
> Please could you rebase this on top of the current git HEAD though;
> some of this has changed.
>
> Also...
>
> > @@ -2140,12 +2125,10 @@ int xen_be_evtchn_unbind(struct xenevtchn_handl=
e *xc, evtchn_port_t port)
> >          return -EFAULT;
> >      }
> >
> > -    qemu_mutex_lock(&s->port_lock);
> > +    QEMU_LOCK_GUARD(&s->port_lock);
> >
> > -    if (port && port !=3D xc->be_port) {
> > -        ret =3D -EINVAL;
> > -        goto out;
> > -    }
> > +    if (port && port !=3D xc->be_port)
> > +        return -EINVAL;
>
> I'm not a great fan of this requirement either, but that return should
> have {} braces around it, shouldn't it?

